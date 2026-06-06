import { db, id, now, toPublicUser } from "../data/store";
import { Listing, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";

export const enrichListing = (listing: Listing) => {
  const seller = db.users.get(listing.sellerId);
  const sellerProfile = [...db.sellerProfiles.values()].find(
    (profile) => profile.userId === listing.sellerId
  );
  const category = db.categories.get(listing.categoryId);
  const images = [...db.listingImages.values()].filter(
    (image) => image.listingId === listing.id
  );
  const reviews = [...db.reviews.values()].filter(
    (review) => review.listingId === listing.id || review.sellerId === listing.sellerId
  );

  return {
    ...listing,
    seller: seller ? toPublicUser(seller) : undefined,
    sellerProfile,
    category,
    images,
    reviews
  };
};

export const listListings = (filters: {
  categoryId?: string;
  q?: string;
  listingType?: string;
  location?: string;
}) => {
  const query = filters.q?.trim().toLowerCase();
  const location = filters.location?.trim().toLowerCase();

  return [...db.listings.values()]
    .filter((listing) => listing.status === "active")
    .filter((listing) => !filters.categoryId || listing.categoryId === filters.categoryId)
    .filter((listing) => !filters.listingType || listing.listingType === filters.listingType)
    .filter((listing) => !location || listing.location.toLowerCase().includes(location))
    .filter((listing) => {
      if (!query) {
        return true;
      }

      const category = db.categories.get(listing.categoryId);
      const seller = db.users.get(listing.sellerId);
      return [
        listing.title,
        listing.description,
        listing.location,
        listing.tags.join(" "),
        category?.name,
        seller?.name
      ]
        .filter(Boolean)
        .some((value) => value!.toLowerCase().includes(query));
    })
    .sort((a, b) => b.createdAt.localeCompare(a.createdAt))
    .map(enrichListing);
};

export const getListing = (listingId: string) => {
  const listing = db.listings.get(listingId);

  if (!listing) {
    throw notFound("Listing not found");
  }

  return enrichListing(listing);
};

export const createListing = (
  user: User,
  input: {
    categoryId: string;
    title: string;
    description: string;
    listingType?: "service" | "product";
    price: number;
    currency?: string;
    location: string;
    tags?: string[];
    imageUrls?: string[];
  }
) => {
  if (user.role !== "seller" && user.role !== "admin") {
    throw forbidden("Only sellers can create listings");
  }

  if (!db.categories.has(input.categoryId)) {
    throw notFound("Category not found");
  }

  const createdAt = now();
  const listing: Listing = {
    id: id(),
    sellerId: user.id,
    categoryId: input.categoryId,
    title: input.title.trim(),
    description: input.description.trim(),
    listingType: input.listingType ?? "service",
    price: input.price,
    currency: input.currency ?? "USD",
    location: input.location.trim(),
    tags: input.tags ?? [],
    status: "active",
    createdAt,
    updatedAt: createdAt
  };

  db.listings.set(listing.id, listing);

  for (const imageUrl of input.imageUrls ?? []) {
    const imageId = id();
    db.listingImages.set(imageId, {
      id: imageId,
      listingId: listing.id,
      url: imageUrl,
      alt: `${listing.title} image`
    });
  }

  return listing;
};

export const updateListing = (
  listingId: string,
  user: User,
  input: Partial<Listing>
) => {
  const listing = db.listings.get(listingId);

  if (!listing) {
    throw notFound("Listing not found");
  }

  if (user.role !== "admin" && listing.sellerId !== user.id) {
    throw forbidden();
  }

  const updated: Listing = {
    ...listing,
    ...input,
    id: listing.id,
    sellerId: listing.sellerId,
    updatedAt: now()
  };

  db.listings.set(updated.id, updated);
  return updated;
};

export const removeListing = (listingId: string, user: User) => {
  const listing = db.listings.get(listingId);

  if (!listing) {
    throw notFound("Listing not found");
  }

  if (user.role !== "admin" && listing.sellerId !== user.id) {
    throw forbidden();
  }

  listing.status = "removed";
  listing.updatedAt = now();
  db.listings.set(listing.id, listing);

  return {
    removed: true,
    listing
  };
};
