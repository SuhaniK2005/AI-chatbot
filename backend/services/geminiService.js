import { GoogleGenAI } from "@google/genai";

const getClient = () => {
  const apiKey = process.env.GEMINI_API_KEY;
  if (!apiKey) return null;
  return new GoogleGenAI({ apiKey });
};

export const getAssistantReply = async ({ userMessage }) => {
  const client = getClient();
  if (!client) {
    const err = new Error("GEMINI_API_KEY is not set. AI responses are not configured.");
    err.statusCode = 500;
    throw err;
  }

  const model = process.env.GEMINI_MODEL || "gemini-flash-latest";

  let response;
  try {
    response = await client.models.generateContent({
      model,
      contents: userMessage,
      config: {
        systemInstruction:
          "You are a simple, patient AI assistant for senior citizens. Use short sentences, clear steps, and friendly tone. Avoid jargon.",
        temperature: 0.4
      }
    });
  } catch (error) {
    const err = new Error("Gemini request failed. Please try again.");
    err.statusCode = Number(error?.status) || 502;
    throw err;
  }

  const content = response?.text;
  if (!content) {
    const err = new Error("No response from Gemini.");
    err.statusCode = 502;
    throw err;
  }

  return content;
};
