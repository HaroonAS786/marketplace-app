export type UserRole = "buyer" | "seller" | "admin";
export type ListingStatus = "draft" | "active" | "paused" | "removed" | "flagged";
export type ListingType = "service" | "product";
export type BookingStatus = "pending" | "accepted" | "declined" | "completed" | "canceled";
export type PaymentStatus = "requires_payment_method" | "requires_capture" | "paid" | "failed" | "refunded";

export interface User {
  id: string;
  name: string;
  email: string;
  passwordHash: string;
  role: UserRole;
  phone?: string;
  createdAt: string;
  updatedAt: string;
}

export type PublicUser = Omit<User, "passwordHash">;

export interface BuyerProfile {
  id: string;
  userId: string;
  location?: string;
  preferredRadiusKm?: number;
  createdAt: string;
  updatedAt: string;
}

export interface SellerProfile {
  id: string;
  userId: string;
  displayName: string;
  bio: string;
  location: string;
  rating: number;
  completedJobs: number;
  verified: boolean;
  responseTime: string;
  createdAt: string;
  updatedAt: string;
}

export interface Category {
  id: string;
  name: string;
  description: string;
  iconName: string;
}

export interface Listing {
  id: string;
  sellerId: string;
  categoryId: string;
  title: string;
  description: string;
  listingType: ListingType;
  price: number;
  currency: string;
  location: string;
  status: ListingStatus;
  tags: string[];
  createdAt: string;
  updatedAt: string;
}

export interface ListingImage {
  id: string;
  listingId: string;
  url: string;
  alt?: string;
}

export interface Favorite {
  id: string;
  userId: string;
  listingId: string;
  createdAt: string;
}

export interface Conversation {
  id: string;
  buyerId: string;
  sellerId: string;
  listingId?: string;
  createdAt: string;
  updatedAt: string;
}

export interface Message {
  id: string;
  conversationId: string;
  senderId: string;
  body: string;
  createdAt: string;
}

export interface BookingRequest {
  id: string;
  buyerId: string;
  sellerId: string;
  listingId: string;
  requestedDate?: string;
  message: string;
  status: BookingStatus;
  createdAt: string;
  updatedAt: string;
}

export interface Payment {
  id: string;
  userId: string;
  listingId?: string;
  bookingRequestId?: string;
  amount: number;
  currency: string;
  status: PaymentStatus;
  provider: string;
  clientSecret: string;
  createdAt: string;
}

export interface Review {
  id: string;
  reviewerId: string;
  sellerId: string;
  listingId?: string;
  bookingRequestId?: string;
  rating: number;
  comment: string;
  createdAt: string;
}
