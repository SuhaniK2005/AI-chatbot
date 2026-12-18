import {
  chatOnce,
  getConversation,
  listConversations
} from "../services/chatService.js";

export const chat = async (req, res) => {
  const { message, conversationId } = req.body || {};

  if (!message || typeof message !== "string") {
    const err = new Error("`message` is required and must be a string.");
    err.statusCode = 400;
    throw err;
  }

  const result = await chatOnce({
    message,
    conversationId,
    userId: req.user.uid
  });
  res.json(result);
};

export const getConversations = async (req, res) => {
  const conversations = await listConversations({ userId: req.user.uid });
  res.json({ conversations });
};

export const getConversationById = async (req, res) => {
  const conversation = await getConversation({
    conversationId: req.params.conversationId,
    userId: req.user.uid
  });
  res.json({ conversation });
};

