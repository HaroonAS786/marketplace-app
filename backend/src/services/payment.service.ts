import { env } from "../config/env";
import { db, id, now } from "../data/store";
import { Payment, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";

export const createPaymentIntent = (
  user: User,
  input: {
    listingId?: string;
    bookingRequestId?: string;
    amount: number;
    currency?: string;
  }
) => {
  if (user.role !== "buyer" && user.role !== "admin") {
    throw forbidden("Only buyers can create payment intents");
  }

  if (input.listingId && !db.listings.has(input.listingId)) {
    throw notFound("Listing not found");
  }

  if (input.bookingRequestId && !db.bookingRequests.has(input.bookingRequestId)) {
    throw notFound("Booking request not found");
  }

  const payment: Payment = {
    id: id(),
    userId: user.id,
    listingId: input.listingId,
    bookingRequestId: input.bookingRequestId,
    amount: input.amount,
    currency: input.currency ?? "USD",
    status: "requires_payment_method",
    provider: env.paymentProvider,
    clientSecret: `mock_market_pi_${id().replace(/-/g, "")}_secret`,
    createdAt: now()
  };

  db.payments.set(payment.id, payment);
  return payment;
};
