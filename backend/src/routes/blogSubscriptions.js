import mysql from "mysql2/promise";
import { Router } from "express";
import { z } from "zod";
import { escapeHtml } from "../paymentReminderSchedule.js";

const sources = [
  ["alpsHiking", "wp_es_emaillist", "Alps Hiking"],
  ["switzerlandTravel", "wp_es_emaillist", "Swiss Travel"],
  ["mySwissKitchen", "swisskitchen_es_emaillist", "Swiss Food"],
];

export function createBlogSubscriptionsRouter({
  config,
  mailer,
  verifyRecaptcha,
  getAdminReceivingEmail,
  createPool = mysql.createPool,
}) {
  const router = Router();
  const pools = new Map();
  const settings = config.tripLeaderAuthorsMysql;
  router.post("/api/public/blog-subscriptions", async (req, res, next) => {
    try {
      const data = z
        .object({
          name: z.string().trim().min(1).max(100),
          email_address: z.string().trim().email().max(190).toLowerCase(),
          news_signup1: z.literal("1").optional(),
          news_signup2: z.literal("2").optional(),
          news_signup3: z.literal("3").optional(),
          recaptcha_token: z.string().max(5000).default(""),
        })
        .parse(req.body);
      const selected = sources.filter((_, i) => data["news_signup" + (i + 1)]);
      if (!selected.length)
        return res.status(400).json({ message: "Select at least one blog." });
      if (
        config.recaptchaEnabled &&
        (!config.recaptchaSecret ||
          !data.recaptcha_token ||
          !(await verifyRecaptcha(data.recaptcha_token)))
      )
        return res
          .status(400)
          .json({ message: "Please complete the verification." });
      if (!settings?.host || !settings.user)
        return res.status(503).json({ message: "Blog signup is unavailable." });
      const failed = [];
      for (const [key, table, title] of selected) {
        try {
          if (!pools.has(key))
            pools.set(
              key,
              createPool({
                host: settings.host,
                port: settings.port,
                user: settings.user,
                password: settings.password,
                database: settings.databases[key],
                connectionLimit: 2,
                queueLimit: 10,
                connectTimeout: 10000,
                ...(settings.ssl ? { ssl: { rejectUnauthorized: true } } : {}),
              }),
            );
          const [result] = await pools.get(key).execute(
            `INSERT INTO \`${table}\`
            (es_email_name,es_email_mail,es_email_status,es_email_created,es_email_viewcount,es_email_group,es_email_guid)
            SELECT ?,?,'Confirmed',NOW(),0,'Public',UUID() FROM DUAL
            WHERE NOT EXISTS (SELECT 1 FROM \`${table}\` WHERE es_email_mail=?)`,
            [data.name, data.email_address, data.email_address],
          );
          if (!result.affectedRows || !mailer) continue;
        } catch (error) {
          if (error.code !== "ER_DUP_ENTRY") {
            failed.push(title);
            console.error("Blog subscription failed", key, error.code);
          }
          continue;
        }
        const from = {
          name: "Alpenwild",
          address: config.smtpFrom || config.smtpUser,
        };
        const name = escapeHtml(data.name);
        const deliveries = await Promise.allSettled([
          mailer.sendMail({
            from,
            to: data.email_address,
            subject: "Thank you for subscribing to our " + title + " Blog",
            html:
              "<p>Dear " +
              name +
              ",</p><p>Thank you for subscribing to our " +
              title +
              " blog.</p>",
          }),
          (async () => {
            const to = await getAdminReceivingEmail();
            if (to)
              await mailer.sendMail({
                from,
                to,
                replyTo: data.email_address,
                subject: title + " - New email subscription",
                html:
                  "<p>" +
                  name +
                  "<br>" +
                  escapeHtml(data.email_address) +
                  "</p>",
              });
          })(),
        ]);
        if (deliveries.some((d) => d.status === "rejected"))
          console.error("Blog subscription email delivery failed", key);
      }
      if (failed.length)
        return res
          .status(503)
          .json({
            message:
              "Unable to subscribe to " + failed.join(", ") + ". Please retry.",
          });
      res.json({ message: "Your blog subscription request is complete." });
    } catch (error) {
      next(error);
    }
  });
  return router;
}
