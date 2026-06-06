# Local Marketplace MVP

A demo-ready local marketplace product with a Flutter mobile app and a Node.js TypeScript backend. It is designed for service marketplaces, local vendors, freelancers, classified businesses, niche communities, and local product sellers.

## Project Structure

- `mobile/` - Flutter app with marketplace, listing, chat, booking, payment-ready, profile, favorites, and seller flows.
- `backend/` - Framework-light Node.js TypeScript API with seeded demo data, JWT auth, role checks, marketplace CRUD, chat-ready messages, bookings, payments, reviews, and admin moderation metrics.
- `docs/api.http` - REST client examples for the required endpoints and demo credentials.

## Backend Quick Start

```bash
cd backend
npm install
npm run build
npm start
```

The API listens on `http://127.0.0.1:4700` by default.

Demo users all use password `password123`:

- Buyer: `buyer@marketplace.test`
- Seller: `nora@marketplace.test`
- Seller: `jamal@marketplace.test`
- Admin: `admin@marketplace.test`

Environment variables:

```bash
PORT=4700
HOST=127.0.0.1
JWT_SECRET=change-me
CORS_ORIGIN=*
PAYMENT_PROVIDER=mock
```

## Mobile Quick Start

```bash
cd mobile
flutter pub get
flutter run
```

The mobile MVP currently uses polished local demo data for the investor/client walkthrough and includes an `ApiService` file ready to connect to the backend endpoints.

## Implemented Mobile Screens

- Splash screen
- Login and signup
- Buyer/seller onboarding
- Marketplace home screen
- Category listing screen
- Search and filter screen
- Listing details screen
- Seller profile screen
- Create listing screen
- Chat screen
- Booking request screen
- Payment-ready checkout screen
- My listings screen
- Favorites screen
- User profile screen

## Implemented Backend Endpoints

- `POST /auth/register`
- `POST /auth/login`
- `GET /categories`
- `GET /listings`
- `GET /listings/:id`
- `POST /listings`
- `PUT /listings/:id`
- `DELETE /listings/:id`
- `POST /favorites`
- `GET /favorites`
- `POST /conversations`
- `GET /conversations`
- `POST /messages`
- `POST /booking-requests`
- `POST /payments/create-intent`
- `POST /reviews`
- `GET /admin/moderation`

## Notes

This MVP uses in-memory storage so it can run quickly without database setup. The domain models mirror the requested database entities and can be moved to PostgreSQL, MySQL, MongoDB, Prisma, or TypeORM in the next iteration.
