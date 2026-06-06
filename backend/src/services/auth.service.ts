import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import { env } from "../config/env";
import { db, id, now, toPublicUser } from "../data/store";
import { BuyerProfile, PublicUser, SellerProfile, User, UserRole } from "../models/domain";
import { badRequest, unauthorized } from "../utils/httpError";

interface AuthResult {
  token: string;
  user: PublicUser;
}

const signToken = (user: User) =>
  jwt.sign(
    {
      sub: user.id,
      email: user.email,
      role: user.role
    },
    env.jwtSecret,
    { expiresIn: "7d" }
  );

const createDefaultProfile = (user: User) => {
  const createdAt = now();

  if (user.role === "buyer" && !db.buyerProfiles.has(user.id)) {
    const profile: BuyerProfile = {
      id: id(),
      userId: user.id,
      preferredRadiusKm: 25,
      createdAt,
      updatedAt: createdAt
    };
    db.buyerProfiles.set(user.id, profile);
  }

  if (user.role === "seller") {
    const sellerAlreadyExists = [...db.sellerProfiles.values()].some(
      (profile) => profile.userId === user.id
    );
    if (!sellerAlreadyExists) {
      const profile: SellerProfile = {
        id: id(),
        userId: user.id,
        displayName: `${user.name}'s Shop`,
        bio: "New local seller profile.",
        location: "Local area",
        rating: 0,
        completedJobs: 0,
        verified: false,
        responseTime: "New seller",
        createdAt,
        updatedAt: createdAt
      };
      db.sellerProfiles.set(profile.id, profile);
    }
  }
};

export const registerUser = async (input: {
  name: string;
  email: string;
  password: string;
  role?: UserRole;
  phone?: string;
}): Promise<AuthResult> => {
  const email = input.email.toLowerCase().trim();
  const existingUser = [...db.users.values()].find((user) => user.email === email);

  if (existingUser) {
    throw badRequest("An account with this email already exists");
  }

  const requestedRole = input.role ?? "buyer";
  const role: UserRole =
    requestedRole === "admin" && [...db.users.values()].some((user) => user.role === "admin")
      ? "buyer"
      : requestedRole;
  const createdAt = now();
  const user: User = {
    id: id(),
    name: input.name.trim(),
    email,
    phone: input.phone?.trim(),
    passwordHash: await bcrypt.hash(input.password, 12),
    role,
    createdAt,
    updatedAt: createdAt
  };

  db.users.set(user.id, user);
  createDefaultProfile(user);

  return {
    token: signToken(user),
    user: toPublicUser(user)
  };
};

export const loginUser = async (input: {
  email: string;
  password: string;
}): Promise<AuthResult> => {
  const email = input.email.toLowerCase().trim();
  const user = [...db.users.values()].find((item) => item.email === email);

  if (!user) {
    throw unauthorized("Invalid email or password");
  }

  const passwordMatches = await bcrypt.compare(input.password, user.passwordHash);

  if (!passwordMatches) {
    throw unauthorized("Invalid email or password");
  }

  return {
    token: signToken(user),
    user: toPublicUser(user)
  };
};
