import { getApps, initializeApp } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";

const getFirebaseAuth = () => {
  if (!getApps().length) {
    initializeApp({ projectId: process.env.FIREBASE_PROJECT_ID });
  }

  return getAuth();
};

export const requireFirebaseAuth = async (req, _res, next) => {
  const token = req.headers.authorization?.match(/^Bearer (.+)$/i)?.[1];
  if (!token) {
    const err = new Error("A Firebase authentication token is required.");
    err.statusCode = 401;
    throw err;
  }

  try {
    req.user = await getFirebaseAuth().verifyIdToken(token);
    next();
  } catch (error) {
    const err = new Error("Your session could not be verified. Please sign in again.");
    err.statusCode = 401;
    throw err;
  }
};
