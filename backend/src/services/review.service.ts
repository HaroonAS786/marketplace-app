import { db, id, now } from "../data/store";
import { Review, User } from "../models/domain";
import { badRequest, notFound } from "../utils/httpError";

export const createReview = (
  user: User,
  input: {
    sellerId: string;
    listingId?: string;
    bookingRequestId?: string;
    rating: number;
    comment: string;
  }
) => {
  const seller = db.users.get(input.sellerId);

  if (!seller) {
    throw notFound("Seller not found");
  }

  if (input.rating < 1 || input.rating > 5) {
    throw badRequest("Rating must be between 1 and 5");
  }

  const review: Review = {
    id: id(),
    reviewerId: user.id,
    sellerId: input.sellerId,
    listingId: input.listingId,
    bookingRequestId: input.bookingRequestId,
    rating: input.rating,
    comment: input.comment.trim(),
    createdAt: now()
  };

  db.reviews.set(review.id, review);

  const sellerProfile = [...db.sellerProfiles.values()].find(
    (profile) => profile.userId === input.sellerId
  );

  if (sellerProfile) {
    const sellerReviews = [...db.reviews.values()].filter(
      (item) => item.sellerId === input.sellerId
    );
    sellerProfile.rating =
      sellerReviews.reduce((sum, item) => sum + item.rating, 0) /
      sellerReviews.length;
    db.sellerProfiles.set(sellerProfile.id, sellerProfile);
  }

  return review;
};
