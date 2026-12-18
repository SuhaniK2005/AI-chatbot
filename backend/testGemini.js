import "dotenv/config";
import { getAssistantReply } from "./services/geminiService.js";

async function testGemini() {
  try {
    const reply = await getAssistantReply({
      userMessage: "Hello! What can you help me with?",
    });

    console.log("Gemini response:");
    console.log(reply);
  } catch (error) {
    console.error("Gemini test failed:");
    console.error(error);
  }
}

testGemini();