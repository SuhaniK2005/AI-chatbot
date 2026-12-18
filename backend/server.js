import cors from "cors";
import dotenv from "dotenv";
import express from "express";

import { connectDb } from "./config/db.js";
import { notFound } from "./middleware/notFound.js";
import { errorHandler } from "./middleware/errorHandler.js";
import healthRoutes from "./routes/healthRoutes.js";
import chatRoutes from "./routes/chatRoutes.js";

dotenv.config();

const app = express();

app.use(express.json({ limit: "1mb" }));
app.use(
  cors({
    origin:
      process.env.NODE_ENV === "production"
        ? process.env.CLIENT_ORIGIN || true
        : (origin, callback) => {
            const isLocalhost = /^http:\/\/localhost(?::\d+)?$/.test(
              origin || ""
            );
            const isConfiguredClient = origin === process.env.CLIENT_ORIGIN;

            callback(null, !origin || isLocalhost || isConfiguredClient);
          },
    credentials: true
  })
);

app.get("/", (_req, res) => {
  res.json({ name: "ai-assistant-backend", status: "ok" });
});

app.use("/api/health", healthRoutes);
app.use("/api/chat", chatRoutes);

app.use(notFound);
app.use(errorHandler);

const PORT = Number(process.env.PORT || 5000);

const startServer = async () => {
  await connectDb();
  app.listen(PORT, () => {
    console.log(`Server listening on port ${PORT}`);
  });
};

startServer().catch((err) => {
  console.error("Failed to start server:", err);
  process.exit(1);
});

