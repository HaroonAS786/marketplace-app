import { db, id, now, toPublicUser } from "../data/store";
import { Conversation, Message, User } from "../models/domain";
import { forbidden, notFound } from "../utils/httpError";

export const createConversation = (
  user: User,
  input: {
    sellerId: string;
    listingId?: string;
  }
) => {
  const seller = db.users.get(input.sellerId);

  if (!seller) {
    throw notFound("Seller not found");
  }

  if (seller.role !== "seller" && seller.role !== "admin") {
    throw notFound("Seller profile not found");
  }

  if (input.listingId && !db.listings.has(input.listingId)) {
    throw notFound("Listing not found");
  }

  const existing = [...db.conversations.values()].find(
    (conversation) =>
      conversation.buyerId === user.id &&
      conversation.sellerId === seller.id &&
      conversation.listingId === input.listingId
  );

  if (existing) {
    return existing;
  }

  const createdAt = now();
  const conversation: Conversation = {
    id: id(),
    buyerId: user.id,
    sellerId: seller.id,
    listingId: input.listingId,
    createdAt,
    updatedAt: createdAt
  };

  db.conversations.set(conversation.id, conversation);
  return conversation;
};

export const listConversations = (user: User) =>
  [...db.conversations.values()]
    .filter(
      (conversation) =>
        user.role === "admin" ||
        conversation.buyerId === user.id ||
        conversation.sellerId === user.id
    )
    .sort((a, b) => b.updatedAt.localeCompare(a.updatedAt))
    .map((conversation) => ({
      ...conversation,
      buyer: db.users.get(conversation.buyerId)
        ? toPublicUser(db.users.get(conversation.buyerId)!)
        : undefined,
      seller: db.users.get(conversation.sellerId)
        ? toPublicUser(db.users.get(conversation.sellerId)!)
        : undefined,
      listing: conversation.listingId
        ? db.listings.get(conversation.listingId)
        : undefined,
      messages: [...db.messages.values()]
        .filter((message) => message.conversationId === conversation.id)
        .sort((a, b) => a.createdAt.localeCompare(b.createdAt))
    }));

export const createMessage = (
  user: User,
  input: {
    conversationId: string;
    body: string;
  }
) => {
  const conversation = db.conversations.get(input.conversationId);

  if (!conversation) {
    throw notFound("Conversation not found");
  }

  if (
    user.role !== "admin" &&
    conversation.buyerId !== user.id &&
    conversation.sellerId !== user.id
  ) {
    throw forbidden();
  }

  const message: Message = {
    id: id(),
    conversationId: conversation.id,
    senderId: user.id,
    body: input.body.trim(),
    createdAt: now()
  };

  db.messages.set(message.id, message);
  conversation.updatedAt = message.createdAt;
  db.conversations.set(conversation.id, conversation);

  return message;
};
