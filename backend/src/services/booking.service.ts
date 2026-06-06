import { db, id, now } from "../data/store";
import { BookingRequest, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";

export const createBookingRequest = (
  user: User,
  input: {
    listingId: string;
    requestedDate?: string;
    message: string;
  }
) => {
  if (user.role !== "buyer" && user.role !== "admin") {
    throw forbidden("Only buyers can send booking requests");
  }

  const listing = db.listings.get(input.listingId);

  if (!listing) {
    throw notFound("Listing not found");
  }

  const createdAt = now();
  const bookingRequest: BookingRequest = {
    id: id(),
    buyerId: user.id,
    sellerId: listing.sellerId,
    listingId: listing.id,
    requestedDate: input.requestedDate,
    message: input.message.trim(),
    status: "pending",
    createdAt,
    updatedAt: createdAt
  };

  db.bookingRequests.set(bookingRequest.id, bookingRequest);
  return bookingRequest;
};
