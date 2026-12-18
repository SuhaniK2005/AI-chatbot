import { Router } from "express";

import { asyncHandler } from "../utils/asyncHandler.js";
import {
  chat,
  getConversationById,
  getConversations
} from "../controllers/chatController.js";
import { requireFirebaseAuth } from "../middleware/firebaseAuth.js";

const router = Router();

router.use(asyncHandler(requireFirebaseAuth));
router.get("/", asyncHandler(getConversations));
router.get("/:conversationId", asyncHandler(getConversationById));
router.post("/", asyncHandler(chat));

export default router;

