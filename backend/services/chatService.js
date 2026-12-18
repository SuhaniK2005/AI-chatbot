import { Conversation } from "../models/Conversation.js";
import { getAssistantReply } from "./geminiService.js";

export const chatOnce = async ({ message, userId, conversationId }) => {
  let conversation;
  if (conversationId) {
    conversation = await Conversation.findOne({ _id: conversationId, userId });
    if (!conversation) {
      const err = new Error("Conversation not found.");
      err.statusCode = 404;
      throw err;
    }
  } else {
    conversation = await Conversation.create({
      userId,
      messages: [{ role: "user", content: message }]
    });
  }

  const assistantReply = await getAssistantReply({
    userMessage: message
  });

  conversation.messages.push({ role: "assistant", content: assistantReply });
  await conversation.save();

  return {
    conversationId: conversation._id.toString(),
    reply: assistantReply
  };
};

export const listConversations = async ({ userId }) =>
  Conversation.find({ userId })
    .select("messages createdAt updatedAt")
    .sort({ updatedAt: -1 })
    .lean();

export const getConversation = async ({ userId, conversationId }) => {
  const conversation = await Conversation.findOne({ _id: conversationId, userId })
    .select("messages createdAt updatedAt")
    .lean();

  if (!conversation) {
    const err = new Error("Conversation not found.");
    err.statusCode = 404;
    throw err;
  }

  return conversation;
};

