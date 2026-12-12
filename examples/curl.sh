#!/usr/bin/env bash
# Kling 4 through the ImagineArt API: start frame (imagineart-2.0), then image-to-video (kling-4.0).
# Needs IMAGINE_API_KEY, curl and jq. Run: bash examples/curl.sh
set -euo pipefail
: "${IMAGINE_API_KEY:?Set IMAGINE_API_KEY (see .env.example)}"
API=https://api.imagine.art/v1
FRAME_PROMPT="Low angle at the waterline of a misty arctic sea, a small red kayak with a kayaker in the foreground, the dark sea surface starting to bulge as a huge whale rises just beside it, cinematic photo"
VIDEO_PROMPT="A huge whale breaches out of a misty arctic sea right beside a small red kayak, water cascading off its body in slow motion while the kayaker freezes in awe. Low angle at the waterline, camera tilting up with the whale. Sound: deep whale call, crashing water, the kayak creaking."

post() { curl -sf "$API/$1" -H "Authorization: Bearer $IMAGINE_API_KEY" -H "Content-Type: application/json" -d "$2"; }
wait_for() {
  while :; do
    s=$(curl -sf "$API/generations/$1/status" -H "Authorization: Bearer $IMAGINE_API_KEY")
    case $(jq -r .data.status <<<"$s") in
      completed) echo "$s"; return ;;
      failed) echo "generation $1 failed" >&2; exit 1 ;;
    esac
    sleep 5
  done
}

id=$(post image/generate "$(jq -n --arg p "$FRAME_PROMPT" '{model: "imagineart-2.0", input: {prompt: $p, aspect_ratio: "16:9"}}')" | jq -r .data.id)
frame=$(wait_for "$id" | jq -r '.data.images[0].url')
echo "start frame: $frame"

id=$(post video/generate "$(jq -n --arg u "$frame" --arg p "$VIDEO_PROMPT" '{model: "kling-4.0", input: {image_url: $u, prompt: $p, duration: "5", "resolution": "720p"}}')" | jq -r .data.id)
wait_for "$id" | jq -r '.data.videos[0].url'
