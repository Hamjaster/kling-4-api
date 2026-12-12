<sub>Last updated 2026-12-12</sub>

# Kling 4 API (Kling 4.0 API, Kling v4, kling-4.0)

**TL;DR:** Kling 4 is Kuaishou's video model for fast, physical motion. Through the ImagineArt API it animates one start image into a 3 to 30 second clip at 720p or 1080p, with sound. It costs $0.093 per second at 720p ($0.465 for a 5 s clip) and $0.141 per second at 1080p.

[![GitHub stars](https://img.shields.io/github/stars/imagine-art/kling-4-api?style=flat&label=stars)](https://github.com/imagine-art/kling-4-api) [![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](./LICENSE) [![Powered by ImagineArt](https://img.shields.io/badge/Powered_by-ImagineArt-111111)](https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=badge)

<p align="center"><img src="./assets/hero.gif" width="800" alt="Kling 4 API example clip: A huge whale breaches out of a misty arctic sea right beside a small red kayak, water cascading off its body i"></p>

<p align="center"><a href="./assets/clips/hero.mp4">▶ Watch with sound</a> · <a href="https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=hero">Try Kling 4 on ImagineArt</a></p>

If this page saved you time, a ⭐ helps other developers find it.

## Kling 4 API price

Checked 2026-12-12 on each provider's own model page, image-to-video, US dollars.

| Clip | ImagineArt | fal | Replicate | Higgsfield | muapi |
|---|---|---|---|---|---|
| 5 s, 720p | **$0.465** | $0.785 | $0.785 | $0.63 | $0.785 |
| 10 s, 1080p | **$1.41** | $2.35 | $2.35 | $1.879 | $2.35 |

Looking for the cheapest Kling 4 API? At these list prices ImagineArt costs less than fal, Replicate, Higgsfield and muapi for every clip in the table. ImagineArt charges 31 credits per second at 720p ($0.093/s) and 47 credits per second at 1080p ($0.141/s). fal's Kling 4 landing page still says API access is coming soon, while its endpoint page lists prices. Higgsfield's 720p rate is below the other providers' list rate. "–" means not listed. [Live Kling 4 price](https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=price).

## Same prompt, 4 models

The same start frame and the same prompt, 5 seconds on each of four video models. Sound is on in every clip.

<p align="center"><img src="./assets/compare.gif" width="800" alt="One tea-pouring prompt and start frame run on Magi 2, Kling 4, Seedance 2.5 and MiniMax H3"></p>
<p align="center"><a href="./assets/clips/compare-grid.mp4">▶ Watch all 4 with sound</a> (each model's sound plays in turn)</p>

| Model | Repo | 5 s clip on ImagineArt | Watch |
|---|---|---|---|
| Magi 2 | [imagine-art/magi-2-api](https://github.com/imagine-art/magi-2-api) | being confirmed | [clip with sound](https://github.com/imagine-art/magi-2-api/blob/main/assets/clips/compare.mp4) |
| Kling 4 | [imagine-art/kling-4-api](https://github.com/imagine-art/kling-4-api) (this page) | $0.465 (720p) | [clip with sound](https://github.com/imagine-art/kling-4-api/blob/main/assets/clips/compare.mp4) |
| Seedance 2.5 | [imagine-art/seedance-2.5-api](https://github.com/imagine-art/seedance-2.5-api) | $0.975 (720p) | [clip with sound](https://github.com/imagine-art/seedance-2.5-api/blob/main/assets/clips/compare.mp4) |
| MiniMax H3 | [imagine-art/minimax-h3-api](https://github.com/imagine-art/minimax-h3-api) | $0.165 (768p) | [clip with sound](https://github.com/imagine-art/minimax-h3-api/blob/main/assets/clips/compare.mp4) |

```text
He pours the tea slowly, steam rising through the sunlight, he sets the kettle down, looks out the window and gives a small smile. Locked-off camera. Sound: kettle pour, cup clink, birds outside, quiet room.
```

<details><summary>Start frame prompt (seedream-v5.5, 16:9)</summary>

```text
Real 35mm film still, eye-level medium shot, 40mm lens. An old man in his late 70s with white stubble, thinning white hair and a lined face, wearing a grey wool cardigan over a plain collared shirt, sits at a small worn wooden kitchen table by a window in the early morning. He holds an old steel kettle with a clearly visible dent in its side, the spout just above an empty clear glass cup on the table, about to pour; nothing is pouring yet, the glass is completely empty and dry. A thin wisp of steam rises from the kettle spout. Very low, warm golden sunrise light comes through the window at a shallow angle, long warm shadows across the table, the steam glowing in the light, a small potted plant on the sill, a simple plain kitchen behind him slightly out of focus. Kodak Portra 400 grain, muted true-to-life colour, real skin texture with pores, age spots and fine wrinkles, real wool texture, real scratches on the steel. Correct hands with five fingers each. No text, no labels, no logos, no watermarks, no CGI sheen, no HDR.
```
</details>

## Contents

- [Kling 4 examples](#kling-4-examples)
- [Quickstart (60 seconds)](#quickstart-60-seconds)
- [Kling 4 parameters](#kling-4-parameters)
- [Kling 4 prompt tips](#kling-4-prompt-tips)
- [FAQ](#faq)
- [Related projects](#related-projects)

## Kling 4 examples

Real Kling 4 clips with the exact prompts that made them. Click a clip to watch with sound, copy the prompt, or run it on ImagineArt.

### Cinematic · 5 s

<a href="./assets/clips/hero.mp4"><img src="./assets/hero.gif" width="640" alt="Kling 4 hero example clip, silent preview"></a>

Video prompt (`kling-4.0`, 5 s, 720p):

```text
A huge whale breaches out of a misty arctic sea right beside a small red kayak, water cascading off its body in slow motion while the kayaker freezes in awe. Low angle at the waterline, camera tilting up with the whale. Sound: deep whale call, crashing water, the kayak creaking.
```

<details><summary>Start frame prompt (imagineart-2.0, 16:9)</summary>

```text
Low angle at the waterline of a misty arctic sea, a small red kayak with a kayaker in the foreground, the dark sea surface starting to bulge as a huge whale rises just beside it, cinematic photo
```
</details>

[Run this prompt on ImagineArt →](https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=example-hero)

### Action · 5 s

<a href="./assets/clips/motion.mp4"><img src="./assets/previews/motion.gif" width="640" alt="Kling 4 motion example clip, silent preview"></a>

Video prompt (`kling-4.0`, 5 s, 720p):

```text
A dancer spins through ankle-deep water in an abandoned warehouse, every step throwing arcs of spray lit by one shaft of sunlight. Camera circles her at waist height. Sound: splashing steps, echoing drips, her breathing.
```

<details><summary>Start frame prompt (imagineart-2.0, 16:9)</summary>

```text
A dancer in a simple grey outfit mid-spin in ankle-deep water inside an abandoned warehouse, arcs of spray around her feet lit by one shaft of sunlight from a high window, waist-height camera, cinematic photo
```
</details>

[Run this prompt on ImagineArt →](https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=example-motion)

### Car · 5 s

<a href="./assets/clips/speed.mp4"><img src="./assets/previews/speed.gif" width="640" alt="Kling 4 speed example clip, silent preview"></a>

Video prompt (`kling-4.0`, 5 s, 720p):

```text
A plain unmarked sports car drifts around a neon-lit hairpin at night, tire smoke billowing into the city lights. No text, decals or logos anywhere. Low drone sweep over the turn. Sound: engine screaming, tires squealing, echo off the buildings.
```

<details><summary>Start frame prompt (imagineart-2.0, 16:9)</summary>

```text
High drone view of a plain unmarked dark grey sports car with no text, decals, stickers or logos anywhere, drifting around a neon-lit hairpin turn at night, tire smoke billowing, city lights all around, cinematic photo
```
</details>

[Run this prompt on ImagineArt →](https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=example-speed)

### Close-up · 5 s

<a href="./assets/clips/detail.mp4"><img src="./assets/previews/detail.gif" width="640" alt="Kling 4 detail example clip, silent preview"></a>

Video prompt (`kling-4.0`, 5 s, 720p):

```text
Close-up of hands tearing open a fresh croissant, flaky layers stretching and crumbs falling in slow motion, soft morning window light. Sound: the crisp crackle of the pastry.
```

<details><summary>Start frame prompt (imagineart-2.0, 16:9)</summary>

```text
Close-up of two hands holding a fresh golden croissant about to tear it open, flaky layers, soft morning window light, shallow depth of field, food photo
```
</details>

[Run this prompt on ImagineArt →](https://platform.imagine.art/models/kling/kling-4?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=example-detail)

## Quickstart (60 seconds)

Get an API key at [platform.imagine.art](https://platform.imagine.art/?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=quickstart), then:

```bash
export IMAGINE_API_KEY=your_key
```

Kling 4 on the API is image-to-video: make a start frame (any image model; here `imagineart-2.0`), then animate it.

### curl

```bash
curl -s https://api.imagine.art/v1/video/generate \
  -H "Authorization: Bearer $IMAGINE_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "kling-4.0", "input": {"image_url": "https://…/start.jpg", "prompt": "the rider leans into the turn as the sun breaks through", "duration": "5", "resolution": "720p"}}'
# -> {"status":"success","data":{"id":"…"}}. Poll GET /v1/generations/<id>/status until data.status is "completed"; the clip is data.videos[0].url
```

Full loop with the start frame and polling: [`examples/curl.sh`](./examples/curl.sh).

### Node.js with [@imagineartofficial/sdk](https://github.com/imagine-art/imagine-js)

```js
import { Imagine } from "@imagineartofficial/sdk"; // npm i @imagineartofficial/sdk

const imagine = new Imagine(); // reads IMAGINE_API_KEY

const frame = await imagine.image.generate({
  model: "imagineart-2.0",
  input: { prompt: "a red motorcycle on a wet coastal road at dawn", aspect_ratio: "16:9" },
});

const clip = await imagine.video.generate({
  model: "kling-4.0",
  input: { image_url: frame.images?.[0]?.url, prompt: "the rider leans into the turn as the sun breaks through", duration: "5", resolution: "720p" },
});

console.log(clip.videos?.[0]?.url);
```

### Kling 4 API in Python

[`examples/python.py`](./examples/python.py) uses `requests` only: `pip install requests && python examples/python.py`.

### CLI and Claude Code (sign-in, no API key)

```bash
npx imagineart video "the rider leans into the turn as the sun breaks through" --model kling-4.0 --image ./start.jpg --duration 5

claude mcp add --transport http --scope user ImagineArt https://mcp.imagine.art   # then ask Claude for a Kling 4 video
```

## Kling 4 parameters

`POST https://api.imagine.art/v1/video/generate` with `{"model": "kling-4.0", "input": {…}}`. Mode: image-to-video.

| Input | Type | Required | Range | Example |
|---|---|---|---|---|
| `image_url` | string (URL) | yes | public image URL, up to 2,048 characters | `"https://…/start.jpg"` |
| `prompt` | string | no | 1 to 2,000 characters | `"A huge whale breaches …"` |
| `duration` | string | no | "3" to "30" seconds | `"5"` |
| `resolution` | string | no | "720p" or "1080p" | `"720p"` |

Output is MP4 with an AAC stereo track. Live list: `GET https://api.imagine.art/v1/models/kling-4.0`.

## Kling 4 prompt tips

Formula: Start image: subject + place + light. Video prompt: action + camera move + `Sound:` what you hear.

- Lead with the action and the physics (`water cascading off its body in slow motion`).
- Name one camera move per clip (`camera tilting up with the whale`).
- Keep text, logos and signs out of the start image: the model keeps whatever is there.
- Use 720p to try ideas, then rerun the keeper at 1080p.

Made a good Kling 4 clip? [Share the prompt](https://github.com/imagine-art/kling-4-api/issues/new?template=share-a-prompt.yml) and it may be added to the examples with credit.

## FAQ

**What is the Kling 4 API price?** 31 credits per second at 720p ($0.093/s) and 47 credits per second at 1080p ($0.141/s). 1 credit is $0.003. Comparison with other providers: [price table](#kling-4-api-price).

**Is there a free tier?** Plans and any free credits are listed on [platform.imagine.art](https://platform.imagine.art/?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=faq-free).

**How do I call the Kling 4 API from Python?** POST JSON to `/v1/video/generate` and poll `/v1/generations/<id>/status`. [`examples/python.py`](./examples/python.py) does it in about 40 lines with `requests`.

**How long can a Kling 4 clip be?** 30 seconds (`duration` "3" to "30").

**Does it generate audio?** Yes. Every example clip came back with an AAC stereo track. Describe the sound in the prompt; there is no input to turn audio off.

**Can I use the videos commercially?** See ImagineArt's terms on [platform.imagine.art](https://platform.imagine.art/?utm_source=github&utm_medium=repo&utm_campaign=kling-4-api&utm_content=faq-terms).

**Kling 4 vs Seedance 2.5: which should I use?** Kling 4: 3 to 30 s, 720p or 1080p. Seedance 2.5: 3 to 12 s, 480p to 1080p, multi-shot prompts. Both made the same tea clip [above](#same-prompt-4-models); see [Seedance 2.5 API](https://github.com/imagine-art/seedance-2.5-api) for its examples.

**Is text-to-video available?** Not through the API: `image_url` is required. Make the start frame with any image model, as in the quickstart.

## Related projects

- [Magi 2 API](https://github.com/imagine-art/magi-2-api): long single takes with sound, 4 to 30 s.
- [Seedance 2.5 API](https://github.com/imagine-art/seedance-2.5-api): multi-shot scenes with sound in one call.
- [MiniMax H3 API](https://github.com/imagine-art/minimax-h3-api): video with stereo sound from one image.
- [ImagineArt JavaScript SDK](https://github.com/imagine-art/imagine-js): `@imagineartofficial/sdk`, typed client with polling and retries.
- [ImagineArt CLI](https://github.com/imagine-art/cli): generate from your terminal and connect the ImagineArt MCP server with `npx imagineart`.
- [ImagineArt Skills](https://github.com/imagine-art/skills): skills for Claude Code, Codex and Cursor that make images, video, music and voice.

If this page saved you time, a ⭐ helps other developers find it. Code is [MIT](./LICENSE); the example clips and frames were made with ImagineArt.
