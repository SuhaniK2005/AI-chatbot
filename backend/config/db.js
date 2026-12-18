import dns from "node:dns";
import mongoose from "mongoose";

dns.setServers(["8.8.8.8", "8.8.4.4"]);

let isConnected = false;

export const connectDb = async () => {
  const uri = process.env.MONGODB_URI;

  if (!uri) {
    console.warn("MONGODB_URI is not set. Starting without database connection.");
    return;
  }

  if (isConnected) return;

  mongoose.set("strictQuery", true);

  await mongoose.connect(uri);
  isConnected = true;

  mongoose.connection.on("error", (err) => {
    console.error("MongoDB connection error:", err);
  });

  console.log("MongoDB connected");
};

export const getDbStatus = () => {
  if (!process.env.MONGODB_URI) return "not_configured";
  if (!isConnected) return "disconnected";
  return "connected";
};

