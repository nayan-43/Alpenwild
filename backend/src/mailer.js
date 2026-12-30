import nodemailer from "nodemailer";
import { z } from "zod";

function normalizeAddress(value) {
  if (!value) return "";
  if (typeof value === "string") return value.trim();
  if (typeof value === "object" && value.address) {
    const name = String(value.name || "").trim();
    const address = String(value.address || "").trim();
    return name ? `${name} <${address}>` : address;
  }
  return "";
}

function normalizeAddressList(value) {
  if (!value) return [];
  if (Array.isArray(value)) {
    return value.flatMap(normalizeAddressList);
  }
  return String(value)
    .split(",")
    .map((entry) => entry.trim())
    .filter(Boolean);
}

function normalizeAttachments(attachments) {
  if (!Array.isArray(attachments) || !attachments.length) return undefined;
  return attachments.map((item) => {
    const content = Buffer.isBuffer(item.content)
      ? item.content.toString("base64")
      : item.content instanceof Uint8Array
        ? Buffer.from(item.content).toString("base64")
        : String(item.content || "");
    return {
      filename: item.filename || "attachment",
      content,
      ...(item.contentType ? { content_type: item.contentType } : {}),
    };
  });
}

function createResendMailer(config) {
  return {
    async sendMail(message) {
      const from =
        normalizeAddress(config.resendFrom) ||
        normalizeAddress(message.from) ||
        normalizeAddress(config.smtpFrom) ||
        normalizeAddress(config.smtpUser);
      const to = normalizeAddressList(message.to);
      const cc = normalizeAddressList(message.cc);
      const bcc = normalizeAddressList(message.bcc);
      const replyTo = normalizeAddressList(message.replyTo || message.reply_to);

      if (!from) {
        throw new Error("Resend sender address (RESEND_FROM) is missing.");
      }
      if (!to.length) {
        throw new Error("Email recipient (to) is missing.");
      }

      const payload = {
        from,
        to,
        subject: String(message.subject || ""),
        ...(message.html ? { html: String(message.html) } : {}),
        ...(message.text ? { text: String(message.text) } : {}),
        ...(cc.length ? { cc } : {}),
        ...(bcc.length ? { bcc } : {}),
        ...(replyTo.length ? { reply_to: replyTo } : {}),
      };

      const attachments = normalizeAttachments(message.attachments);
      if (attachments) payload.attachments = attachments;

      const response = await fetch("https://api.resend.com/emails", {
        method: "POST",
        headers: {
          Authorization: `Bearer ${config.resendApiKey}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify(payload),
      });

      const body = await response.json().catch(() => ({}));
      if (!response.ok) {
        const detail = body?.message || body?.error || `HTTP ${response.status}`;
        const error = new Error(`Resend API error: ${detail}`);
        error.status = response.status;
        error.response = body;
        throw error;
      }

      return { messageId: body?.id || "" };
    },
  };
}

function parseSenderObject(value, source) {
  const address = typeof value === "string" ? value : value?.address;
  // Dashboard values can retain the surrounding quotes that dotenv removes.
  const raw = String(address || "").trim().replace(/^(["'])(.*)\1$/, "$2").trim();
  if (!raw) return null;
  const match = raw.match(/^([^<>]*)<([^<>]+)>$/);
  const email = (match ? match[2] : raw).trim();
  if (!z.string().email().safeParse(email).success) {
    throw new Error(`Invalid Brevo sender in ${source}. Set BREVO_FROM to a single verified email address.`);
  }
  const name = String(value?.name || match?.[1] || "").trim().replace(/^"|"$/g, "");
  return name ? { name, email } : { email };
}

function createBrevoMailer(config) {
  return {
    async sendMail(message) {
      const sender =
        parseSenderObject(config.brevoFrom, "BREVO_FROM") ||
        parseSenderObject(message.from, "message.from") ||
        parseSenderObject(config.smtpFrom, "SMTP_FROM") ||
        parseSenderObject(config.smtpUser, "SMTP_USER");
      const to = normalizeAddressList(message.to).map((email) => ({ email }));
      const cc = normalizeAddressList(message.cc).map((email) => ({ email }));
      const bcc = normalizeAddressList(message.bcc).map((email) => ({ email }));
      const replyToList = normalizeAddressList(
        message.replyTo || message.reply_to,
      );

      if (!sender?.email) {
        throw new Error("Brevo sender address (BREVO_FROM) is missing.");
      }
      if (!to.length) {
        throw new Error("Email recipient (to) is missing.");
      }

      const payload = {
        sender,
        to,
        subject: String(message.subject || ""),
        ...(message.html ? { htmlContent: String(message.html) } : {}),
        ...(message.text ? { textContent: String(message.text) } : {}),
        ...(cc.length ? { cc } : {}),
        ...(bcc.length ? { bcc } : {}),
        ...(replyToList.length ? { replyTo: { email: replyToList[0] } } : {}),
      };

      const attachments = normalizeAttachments(message.attachments);
      if (attachments) {
        payload.attachment = attachments.map((item) => ({
          name: item.filename,
          content: item.content,
        }));
      }

      const response = await fetch("https://api.brevo.com/v3/smtp/email", {
        method: "POST",
        headers: {
          "api-key": config.brevoApiKey,
          "Content-Type": "application/json",
          Accept: "application/json",
        },
        body: JSON.stringify(payload),
      });

      const body = await response.json().catch(() => ({}));
      if (!response.ok) {
        const detail = body?.message || body?.code || `HTTP ${response.status}`;
        const error = new Error(`Brevo API error: ${detail}`);
        error.status = response.status;
        error.response = body;
        throw error;
      }

      return { messageId: body?.messageId || "" };
    },
  };
}

export function createMailer(config) {
  if (config.brevoApiKey) {
    return createBrevoMailer(config);
  }
  if (config.resendApiKey) {
    return createResendMailer(config);
  }
  if (config.smtpHost && config.smtpUser && config.smtpPassword) {
    return nodemailer.createTransport({
      host: config.smtpHost,
      port: config.smtpPort,
      secure: config.smtpPort === 465,
      auth: { user: config.smtpUser, pass: config.smtpPassword },
      connectionTimeout: 15000,
      greetingTimeout: 15000,
      socketTimeout: 30000,
    });
  }
  return null;
}

export function hasEmailConfig(config) {
  return Boolean(
    config.brevoApiKey ||
      config.resendApiKey ||
      (config.smtpHost && config.smtpUser && config.smtpPassword),
  );
}
