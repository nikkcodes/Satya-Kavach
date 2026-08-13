import 'dotenv/config';
import { embedText, callGeminiAPI } from './api/services/geminiService.js';

async function test() {
  console.log("=== TESTING EMBEDDING & PIPELINE ===");
  const vec = await embedText("is kcr the cm of telangana");
  console.log("Embedding result:", vec ? `✅ Generated ${vec.length} vector dims` : "⚠️ Null returned");

  const result = await callGeminiAPI("is kcr the cm of telangana");
  console.log("\n🎉 ANALYSIS VERDICT:", result.verdict, "| confidence:", result.confidence);
  console.log("Explanation:", result.explanation);
}

test();
