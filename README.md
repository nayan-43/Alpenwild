<p align="center">
  <img src="./uploads/1_1625721414_1_1625662529_1_1518177529_logo.png" alt="Alpenwild" width="285">
</p>

<h1 align="center">Alpenwild</h1>
<p align="center">Alpine travel planning, reservations, and tour management</p>

## Technology stack

| Area | Technologies |
| --- | --- |
| Frontend | React 19, React Router 7, Vite 8, Bootstrap 5 |
| Backend | Node.js, Express 5, Zod |
| Data | PostgreSQL on Supabase for site and booking data, MySQL for WordPress content |
| Images and documents | Cloudinary, Sharp, PDFKit |
| Payments and email | Authorize.Net, Brevo |
| Hosting | Render |

## About Alpenwild

Alpenwild helps travelers plan hiking, trekking, and cultural tours in the European Alps. Visitors can compare departures, explore daily itineraries, meet trip leaders, and reserve a place on a tour. After booking, they can return to pay an outstanding balance.

The website and staff dashboard share the same trip and reservation data. When staff update a departure or revise an itinerary, travelers see those changes on the public site.

## Features

### For travelers

- **Find a trip** using the trip finder, departure calendar, or site search.
- **Explore a tour** through daily itineraries, photo galleries, FAQs, and trip leader profiles.
- **Book a departure** and provide guest details, room preferences, and dietary requirements.
- **Make payments** toward a reservation or invoice and receive an email confirmation with a PDF invoice.
- **Shop for gear** by browsing product categories, selecting options, and checking out online.
- **Stay connected** by requesting a call, joining the newsletter, or entering a photo contest.

### For staff

- **Manage tours** by editing departures, prices, itineraries, galleries, and trip leader profiles.
- **Manage reservations** by reviewing guest details, updating booking status, and exporting booking records to CSV.
- **Handle payments** by issuing invoices, sharing payment links, reviewing transactions, and processing refunds.
- **Run the shop** by maintaining products, options, discounts, and orders.
- **Publish site content** including banners, promotions, testimonials, and information pages.
- **Manage outreach** by reviewing mailing list entries, moderating contest submissions, and downloading contest files.

## Developer documentation

See the [Developer Guide](./DEVELOPER_GUIDE.md) for local setup, configuration, scheduled jobs, and media migration.
