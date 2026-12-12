// Kling 4 through the ImagineArt API with @imagineartofficial/sdk.
// npm i @imagineartofficial/sdk, set IMAGINE_API_KEY, then: node examples/node.mjs
import { Imagine } from "@imagineartofficial/sdk";

const FRAME_PROMPT = "Low angle at the waterline of a misty arctic sea, a small red kayak with a kayaker in the foreground, the dark sea surface starting to bulge as a huge whale rises just beside it, cinematic photo";
const VIDEO_PROMPT = "A huge whale breaches out of a misty arctic sea right beside a small red kayak, water cascading off its body in slow motion while the kayaker freezes in awe. Low angle at the waterline, camera tilting up with the whale. Sound: deep whale call, crashing water, the kayak creaking.";

const imagine = new Imagine(); // reads IMAGINE_API_KEY

const frame = await imagine.image.generate({
  model: "imagineart-2.0",
  input: { prompt: FRAME_PROMPT, aspect_ratio: "16:9" },
});
console.log("start frame:", frame.images?.[0]?.url);

const clip = await imagine.video.generate(
  { model: "kling-4.0", input: { image_url: frame.images?.[0]?.url, prompt: VIDEO_PROMPT, duration: "5", resolution: "720p" } },
  { timeoutMs: 15 * 60_000 },
);
console.log("video:", clip.videos?.[0]?.url);
