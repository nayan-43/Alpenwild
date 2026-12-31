# Alpenwild

This is the React + Node + PostgreSQL application for Alpenwild.

The structure is now split into `frontend` and `backend`:

- `frontend`: React public entry point and `/administrator` dashboard/banner section
- `backend`: Express API, PostgreSQL connection, uploads and migrations

## Current scope

- React admin shell matching the existing AdminLTE visual language
- Dashboard summary cards
- Banner list
- Add banner with image upload
- Active/inactive status toggle
- Delete banner
- PostgreSQL migration extends the existing `alpenwild_administrator_tbl` and creates application tables

## Run locally

1. Copy `.env.example` to `.env` and set `DATABASE_URL` to your PostgreSQL database. The API requires PostgreSQL and will not start without this setting.
2. Run `npm install` inside this folder.
3. Ensure the existing `alpenwild_*` tables and data are present in PostgreSQL.
4. For a brand-new PostgreSQL database, run `npm run db:migrate`. The migration creates the complete schema only; it does not import existing records. Do not run it against an already-populated database.
5. Run `npm run dev`.
6. Open `http://localhost:5173` for the React public entry point or `http://localhost:5173/administrator` for administration.

The schema migration is generated from the imported PHP-compatible PostgreSQL structure and contains 55 `alpenwild_*` tables plus their sequences, indexes, and constraints. Administrator authentication relies on the existing `administrator_password` field.

The original MySQL dump contains 55 tables, including the external WordPress `wp_posts` table. That table is intentionally not included because trip-leader author data is read from separate configured WordPress MySQL databases. PostgreSQL adds `alpenwild_public_trip_payment_request_tbl` for payment-request idempotency and `product_attribute_value_status` for active/inactive product attribute values. MySQL `ENUM` columns were converted to PostgreSQL `character varying` values; application validation continues to restrict their allowed values.

Public forms do not require administrator authentication. Set `VITE_ENABLE_RECAPTCHA=false` in `.env` to disable CAPTCHA on public forms; set it to `true` and provide `VITE_RECAPTCHA_SITE_KEY` (the public Google site key) and `RECAPTCHA_SECRET` (the private server-side key) to enable reCAPTCHA on every form and server-side verification. Change `VITE_RECAPTCHA_SITE_KEY` once to update the key used by all frontend CAPTCHA widgets. Restart the Vite development server or rebuild the frontend after changing Vite environment variables. SMTP settings (`SMTP_HOST`, `SMTP_USER`, `SMTP_PASSWORD`, and `SMTP_FROM`) are required for callback email and admin password recovery. Callback email goes to `CALLBACK_RECIPIENT_EMAIL`; admin recovery sends a PHP-compatible generated password to the same recipients used by the PHP recovery page and updates only `administrator_password` using the PHP MD5 format. Public and admin images are served from the application's local `uploads` directory.

Successful public trip bookings use email template 6, attach a generated PDF invoice, and send only to the customer's submitted email address. Internal Alpenwild recipients remain disabled. On approved payment, the customer is redirected to the thank-you page with the PHP success alert: "Booking added successfully. Please enter another." Declined payments display the gateway message in the PHP-style red alert and remove the failed booking/payment records.

Make a Payment follows the PHP approval flow: an existing customer and active booking are required, payments must be at least $50 and cannot exceed the remaining balance, and a payment is recorded only after Authorize.Net approval. Approved payments update the booking balance and send the customer the matching partial-payment or paid-in-full email template with a PDF invoice, then redirect to the thank-you page. Declined payments are not retained. Internal Alpenwild recipients remain disabled for payment emails.

## Public shop, contests, and sitemap

- The public header menu is loaded from active static pages assigned to “Self In Header”, ordered by their configured display order. When the PHP trip-menu placeholder (static page ID `7`) has children, the API inserts active trip types and their active trips in the same order and with the PHP routes.
- The shop is available at `/category/:slug`, `/product/:slug`, `/cart`, and `/checkout`. The cart is kept in the visitor's browser. Checkout reloads product and option prices on the server, revalidates discount dates and selections, applies the PHP shipping rule, and charges with the existing backend-only Authorize.Net configuration (`AUTHORIZE_NET_LOGIN`, `AUTHORIZE_NET_TRANSACTION_KEY`, and `AUTHORIZE_NET_SANDBOX`). Like the PHP flow, it creates the order only after payment approval and never stores the card number, expiration, or CVV. Configure production gateway credentials and SMTP before accepting live orders.
- The public contest form, approved-entry gallery, and rules render on the static page with ID `3903`; contest rules are read from static page ID `3904`. Submissions are pending approval and accept at most 10 JPG/PNG/GIF images per entry. Configure `CONTEST_UPLOAD_SUBDIR`, `VITE_RECAPTCHA_SITE_KEY`, `RECAPTCHA_SECRET`, and SMTP for production. The submission handler enforces each contest's active dates and configured image dimensions and maximum size.
- `/sitemap.xml` is generated dynamically from active static pages, trip types, and trips, plus the homepage and blog. It requires no scheduled job. Set `CLIENT_ORIGIN` to the canonical production site origin so sitemap URLs use the public hostname.
- `crondeleteunwantedfile.php` is intentionally not ported: it deletes files from served directories and writes PHP/Apache rules to those paths. Do not run it against the React deployment. Configure the production web server so uploaded/static files cannot execute PHP or other scripts instead.

## Scheduled jobs

The backend includes standalone scripts intended to be run by the production host's scheduler (not from React or as part of the API server):

- `npm run cron:payment-reminders` previews bookings eligible under the PHP rules. It sends nothing unless invoked with `npm run cron:payment-reminders -- --send`. Sending requires `Reminder_Email` to be `On`, SMTP settings, `JWT_SECRET`, and `CLIENT_ORIGIN` set to the deployed public React site URL. Like PHP, it sends a customer copy and a separate copy to the two internal recipients; it does not mark reminders as sent, so repeated runs on an eligible date send again. React payment links are signed and use the new payment page instead of PHP's legacy `paymetsnow.php` URLs.
- `npm run cron:cleanup-unsuccessful-bookings` previews the exact zero-payment and booking-ID-zero records targeted by the PHP cleanup. It deletes nothing unless invoked with `npm run cron:cleanup-unsuccessful-bookings -- --execute`. Review the preview before enabling it; it intentionally preserves the legacy PHP rule, which has no booking-age limit.

Use the hosting provider's scheduler to set the intended frequency and timezone after verifying the old site's actual cron configuration. The payment reminder uses PostgreSQL `CURRENT_DATE`, so configure the database session timezone to match the legacy PHP site's timezone. Run both commands manually in preview mode first and retain scheduler logs. The old `crondeleteunwantedfile.php` is not migrated; configure static-file restrictions in the deployed web server instead.

To keep a Supabase free project from being considered inactive, schedule an HTTP GET request to `https://YOUR-RENDER-SERVICE.onrender.com/api/health` with a service such as cron-job.org. This public health endpoint runs `SELECT 1` against PostgreSQL and returns HTTP 200 only when the database responds. A daily request should provide database activity; if also keeping Render's free web service awake is desired, schedule it more frequently than Render's current inactivity window. Render may take longer to answer while waking from sleep, so configure the cron service's request timeout accordingly. Supabase free-tier pause rules can change; confirm the project remains active in the Supabase dashboard.

## Cloudinary uploads

Set `CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, and `CLOUDINARY_API_SECRET` to enable Cloudinary storage. New admin uploads are sent to Cloudinary and database filename fields remain unchanged. Existing local files continue to be served when present; missing local files are redirected to Cloudinary.

Admin image uploads accept source files up to 50 MB. Images larger than 9 MB are re-encoded to at most 9 MB while preserving their original dimensions when possible; dimensions are reduced only if quality adjustments are insufficient. The browser-uploaded temporary source is not modified in place. If an image cannot be optimized to that size, the upload returns a validation error; keep a copy of the original.

Migrate the existing upload folder with:

```bash
npm run storage:migrate-cloudinary
```

The migration preserves the original folder structure under Cloudinary's `alpenwild/` Media Library folder, skips `.thumbnail-cache`, `.htaccess`, and `.gitkeep`, and can be rerun safely without overwriting existing Cloudinary assets. Public IDs stay under `alpenwild/` so existing delivery URLs continue working, including assets with Unicode filenames. Reserved characters in public IDs are mapped deterministically, and delivery/deletion use the same mapping. Uploads use a sanitized ASCII multipart filename to avoid HTTP header encoding issues. Supported images, including TIFF, larger than 9 MB are optimized to at most 9 MB in a temporary copy, preserving original dimensions when possible; originals remain unchanged. Other unsupported or invalid files still report an error. Audio and other raw files are not compressed automatically and must meet Cloudinary's upload limit. Transient network and server errors are retried up to three times with increasing delays. It uploads directly rather than making an Admin API lookup for every file, avoiding Cloudinary's 500-operation Admin API rate limit; existing assets are reported as skipped. Use `UPLOAD_CONCURRENCY=4` to adjust upload concurrency. To diagnose a migration failure before retrying the full folder, set `UPLOAD_MIGRATION_LIMIT=1` to process only the first file. The migration may take several hours for the full 6.5 GB folder.

## Blog subscriptions

Newsletter signup stores interests only in the Alpenwild mailing list.
The newsletter uses PostgreSQL. Blog subscriptions use the three MySQL databases configured for
trip leader authors. Import existing subscriber tables to preserve subscription history.
For empty staging tables, run backend/scripts/blog-subscriptions.mysql.sql separately in Alps
Hiking and Switzerland Travel, and backend/scripts/blog-subscriptions-kitchen.mysql.sql in
My Swiss Kitchen. The separate blog submission API requires SELECT and INSERT on those tables.
The PHP site had no dedicated blog signup page, so the React site provides no link or page for it.
