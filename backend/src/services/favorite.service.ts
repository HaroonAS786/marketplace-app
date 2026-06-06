import { db, id, now } from "../data/store";
import { User } from "../models/domain";
import { notFound } from "../utils/httpError";
import { enrichListing } from "./listing.service";

export const createFavorite = (user: User, listingId: string) => {
  if (!db.listings.has(listingId)) {
    throw notFound("Listing not found");
  }

  const existing = [...db.favorites.values()].find(
    (favorite) => favorite.userId === user.id && favorite.listingId === listingId
  );

  if (existing) {
    return existing;
  }

  const favorite = {
    id: id(),
    userId: user.id,
    listingId,
    createdAt: now()
  };

  db.favorites.set(favorite.id, favorite);
  return favorite;
};

export const listFavorites = (user: User) =>
  [...db.favorites.values()]
    .filter((favorite) => favorite.userId === user.id)
    .sort((a, b) => b.createdAt.localeCompare(a.createdAt))
    .map((favorite) => ({
      ...favorite,
      listing: enrichListing(db.listings.get(favorite.listingId)!)
    }));
