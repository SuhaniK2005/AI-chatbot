import { getDbStatus } from "../config/db.js";

export const getHealth = (_req, res) => {
  res.json({
    status: "ok",
    db: getDbStatus()
  });
};

