export const errorHandler = (err, _req, res, _next) => {
  const statusCode = Number(err?.statusCode || 500);

  if (statusCode >= 500) {
    console.error(err);
  }

  res.status(statusCode).json({
    error: err?.message || "Internal Server Error"
  });
};

