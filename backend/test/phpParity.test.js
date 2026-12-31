import test from "node:test";
import assert from "node:assert/strict";
import { legacyDestination } from "../src/legacyDestination.js";
import aliases from "../src/legacyRedirects.json" with { type: "json" };
import { createTripPaymentsRouter } from "../src/routes/tripPayments.js";
import { createBlogSubscriptionsRouter } from "../src/routes/blogSubscriptions.js";

test("PHP redirects keep unsigned bookings private and resolve to local routes", () => {
  assert.equal(
    legacyDestination("/paymetsnow.php", { bookingid: "10", type: "due" }),
    "/staticpage/make-a-payment/?legacy=1",
  );
  assert.equal(
    legacyDestination("/trip_gallery.php", { trip_slug: "test" }),
    "/trip/test/gallery/",
  );
  assert.equal(
    legacyDestination("/page.php", { static_page_slug: "../admin" }),
    null,
  );
  for (const [source, target] of Object.entries(aliases)) {
    assert.match(target, /^\/(?!\/)/);
    const visited = new Set([source]);
    let next = target;
    while (next && next.startsWith("/")) {
      const url = new URL(next, "https://example.org");
      assert(
        !visited.has(url.pathname + url.search),
        "redirect loop at " + next,
      );
      visited.add(url.pathname + url.search);
      next = legacyDestination(
        url.pathname,
        Object.fromEntries(url.searchParams),
      );
    }
  }
});

async function post(router, body) {
  const handler = router.stack[0].route.stack[0].handle;
  const res = {
    status(code) {
      this.code = code;
      return this;
    },
    json(value) {
      this.body = value;
    },
  };
  await handler({ body }, res, (e) => {
    throw e;
  });
  return res;
}
for (const invoiceOnly of [false, true])
  test(
    "approved " +
      (invoiceOnly ? "activity" : "trip") +
      " payment sends separate staff details and both invoices",
    async () => {
      const sent = [],
        sql = [];
      const query = async (text, params) => {
        sql.push(text);
        if (text.includes("FROM alpenwild_user_tbl"))
          return {
            rows: [{ user_id: 2, user_email_address: "test@example.org" }],
          };
        if (text.includes("SELECT b.trips_booking_id"))
          return { rows: [{ id: 4, due: 200 }] };
        if (text.includes("INSERT INTO alpenwild_trips_payment_tbl"))
          assert.equal(params[0], invoiceOnly ? null : 4);
        if (text.includes("email_template_subject")) {
          assert.equal(params[0], 2);
          return { rows: [{ email_template_subject: "Invoice" }] };
        }
        return { rowCount: 1, rows: [{ id: 11, due: 100 }] };
      };
      const router = createTripPaymentsRouter({
        query,
        pool: { connect: async () => ({ query, release() {} }) },
        config: {
          authorizeNetLogin: "test",
          authorizeNetTransactionKey: "test",
        },
        mailer: { sendMail: async (message) => sent.push(message) },
        getSiteTitle: async () => "Test",
        authorizeNetCharge: async () => ({
          approved: true,
          transactionId: "abc",
        }),
        createTripBookingInvoicePdf: async () => Buffer.from("test"),
        calculateBookingPaymentDueDate: () => null,
        createPaymentConfirmationHtml: () => "<p>Paid</p>",
      });
      const res = await post(router, {
        ...(invoiceOnly
          ? { payment_type: "other", activity_name: "<Adventure>" }
          : { trip_id: 7 }),
        client_request_id: crypto.randomUUID(),
        email: "test@example.org",
        name_on_card: "Example",
        billing_address: "Test",
        city: "Example",
        state: "UT",
        zipcode: "12345",
        amount: 100,
        credit_card_number: "4111111111111111",
        credit_card_last_four: "1111",
        credit_card_expire_year: new Date().getFullYear() + 1,
        credit_card_expire_month: "01",
        credit_card_cvv_number: "123",
      });
      assert.equal(res.code, 201);
      assert.equal(
        sql.some((q) => q.includes("alpenwild_trips_booking_tbl")),
        !invoiceOnly,
      );
      assert.equal(sent.length, 3);
      assert.equal(sent[1].to, "test@example.org");
      assert.equal(sent[2].to, sent[0].to);
      assert.notEqual(sent[1].to, sent[0].to);
      assert.equal(
        sent[1].attachments[0].content,
        sent[2].attachments[0].content,
      );
      assert(!JSON.stringify(sent).includes("4111111111111111"));
      if (invoiceOnly) assert.match(sent[0].html, /&lt;Adventure&gt;/);
    },
  );
test("blog selections target only the selected lists and skip duplicate notifications", async () => {
  const sent = [],
    db = [];
  const router = createBlogSubscriptionsRouter({
    config: {
      tripLeaderAuthorsMysql: {
        host: "test",
        user: "test",
        databases: { mySwissKitchen: "food", alpsHiking: "hike" },
      },
    },
    createPool: ({ database }) => ({
      execute: async (sql) => {
        db.push(database);
        return [{ affectedRows: database === "food" ? 1 : 0 }];
      },
    }),
    getAdminReceivingEmail: async () => "admin@example.org",
    mailer: { sendMail: async (m) => sent.push(m) },
  });
  const result = await post(router, {
    news_signup1: "1",
    news_signup3: "3",
    name: "Test",
    email_address: "sample@example.org",
  });
  assert.deepEqual(db, ["hike", "food"]);
  assert.equal(sent.length, 2);
  assert.ok(result.body.message);
});
