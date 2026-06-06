import { randomUUID } from "node:crypto";
import bcrypt from "bcryptjs";
import {
  BookingRequest,
  BuyerProfile,
  Category,
  Conversation,
  Favorite,
  Listing,
  ListingImage,
  Message,
  Payment,
  PublicUser,
  Review,
  SellerProfile,
  User
} from "../models/domain";

export const now = () => new Date().toISOString();
export const id = () => randomUUID();

export const db = {
  users: new Map<string, User>(),
  buyerProfiles: new Map<string, BuyerProfile>(),
  sellerProfiles: new Map<string, SellerProfile>(),
  categories: new Map<string, Category>(),
  listings: new Map<string, Listing>(),
  listingImages: new Map<string, ListingImage>(),
  favorites: new Map<string, Favorite>(),
  conversations: new Map<string, Conversation>(),
  messages: new Map<string, Message>(),
  bookingRequests: new Map<string, BookingRequest>(),
  payments: new Map<string, Payment>(),
  reviews: new Map<string, Review>()
};

export const toPublicUser = (user: User): PublicUser => {
  const { passwordHash: _passwordHash, ...publicUser } = user;
  return publicUser;
};

const createSeedUser = async (
  name: string,
  email: string,
  role: User["role"],
  phone?: string
) => {
  const createdAt = now();
  const user: User = {
    id: id(),
    name,
    email,
    role,
    phone,
    passwordHash: await bcrypt.hash("password123", 10),
    createdAt,
    updatedAt: createdAt
  };

  db.users.set(user.id, user);
  return user;
};

const seedCategories = () => {
  const categories: Category[] = [
    {
      id: "home-services",
      name: "Home Services",
      description: "Cleaning, repairs, assembly, landscaping, and local help.",
      iconName: "home_repair_service"
    },
    {
      id: "freelance",
      name: "Freelance",
      description: "Design, writing, marketing, tech, admin, and consulting.",
      iconName: "work"
    },
    {
      id: "local-products",
      name: "Local Products",
      description: "Handmade goods, furniture, decor, food products, and finds.",
      iconName: "storefront"
    },
    {
      id: "events-lessons",
      name: "Events and Lessons",
      description: "Tutoring, workshops, fitness sessions, and local experiences.",
      iconName: "event"
    }
  ];

  categories.forEach((category) => db.categories.set(category.id, category));
};

const createSeller = async (input: {
  name: string;
  email: string;
  displayName: string;
  bio: string;
  location: string;
  rating: number;
  completedJobs: number;
  responseTime: string;
}) => {
  const user = await createSeedUser(input.name, input.email, "seller");
  const createdAt = now();
  const seller: SellerProfile = {
    id: id(),
    userId: user.id,
    displayName: input.displayName,
    bio: input.bio,
    location: input.location,
    rating: input.rating,
    completedJobs: input.completedJobs,
    verified: true,
    responseTime: input.responseTime,
    createdAt,
    updatedAt: createdAt
  };

  db.sellerProfiles.set(seller.id, seller);
  return { user, seller };
};

const createListing = (input: {
  sellerId: string;
  categoryId: string;
  title: string;
  description: string;
  listingType: Listing["listingType"];
  price: number;
  currency: string;
  location: string;
  tags: string[];
  imageUrl: string;
}) => {
  const createdAt = now();
  const listing: Listing = {
    id: id(),
    sellerId: input.sellerId,
    categoryId: input.categoryId,
    title: input.title,
    description: input.description,
    listingType: input.listingType,
    price: input.price,
    currency: input.currency,
    location: input.location,
    tags: input.tags,
    status: "active",
    createdAt,
    updatedAt: createdAt
  };

  db.listings.set(listing.id, listing);
  const imageId = id();
  db.listingImages.set(imageId, {
    id: imageId,
    listingId: listing.id,
    url: input.imageUrl,
    alt: `${listing.title} image`
  });

  return listing;
};

export const seedDemoData = async () => {
  if (db.users.size > 0) {
    return;
  }

  seedCategories();

  await createSeedUser("Marketplace Admin", "admin@marketplace.test", "admin");

  const buyer = await createSeedUser(
    "Ethan Clark",
    "buyer@marketplace.test",
    "buyer",
    "+1 555 0188"
  );
  const createdAt = now();
  db.buyerProfiles.set(buyer.id, {
    id: id(),
    userId: buyer.id,
    location: "Austin, TX",
    preferredRadiusKm: 25,
    createdAt,
    updatedAt: createdAt
  });

  const nora = await createSeller({
    name: "Nora Smith",
    email: "nora@marketplace.test",
    displayName: "Nora's Local Studio",
    bio: "Custom furniture, home styling, and local creative services.",
    location: "Austin, TX",
    rating: 4.8,
    completedJobs: 84,
    responseTime: "Usually responds in 15 minutes"
  });

  const jamal = await createSeller({
    name: "Jamal Reed",
    email: "jamal@marketplace.test",
    displayName: "Reed Digital Help",
    bio: "Freelance tech support, website tune-ups, and small business automation.",
    location: "London, UK",
    rating: 4.9,
    completedJobs: 132,
    responseTime: "Usually responds in 20 minutes"
  });

  createListing({
    sellerId: nora.user.id,
    categoryId: "home-services",
    title: "Weekend Home Styling Consultation",
    description: "Two-hour styling consultation for apartments, rentals, and small homes.",
    listingType: "service",
    price: 120,
    currency: "USD",
    location: "Austin, TX",
    tags: ["interior", "home", "consultation"],
    imageUrl: "https://example.com/home-styling.jpg"
  });

  createListing({
    sellerId: nora.user.id,
    categoryId: "local-products",
    title: "Handmade Oak Side Table",
    description: "Locally made side table with a natural oil finish and clean modern lines.",
    listingType: "product",
    price: 240,
    currency: "USD",
    location: "Austin, TX",
    tags: ["furniture", "wood", "handmade"],
    imageUrl: "https://example.com/oak-table.jpg"
  });

  createListing({
    sellerId: jamal.user.id,
    categoryId: "freelance",
    title: "Small Business Website Tune-Up",
    description: "Improve homepage clarity, fix broken links, and optimize basic SEO.",
    listingType: "service",
    price: 180,
    currency: "GBP",
    location: "London, UK",
    tags: ["website", "seo", "business"],
    imageUrl: "https://example.com/website-tuneup.jpg"
  });
};
