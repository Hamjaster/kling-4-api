"""Kling 4 through the ImagineArt API: start frame (imagineart-2.0), then image-to-video (kling-4.0).

pip install requests, set IMAGINE_API_KEY, then: python examples/python.py
"""
import os
import sys
import time

import requests

API = "https://api.imagine.art/v1"
KEY = os.environ.get("IMAGINE_API_KEY") or sys.exit("Set IMAGINE_API_KEY (see .env.example)")
HEADERS = {"Authorization": f"Bearer {KEY}"}

FRAME_PROMPT = "Low angle at the waterline of a misty arctic sea, a small red kayak with a kayaker in the foreground, the dark sea surface starting to bulge as a huge whale rises just beside it, cinematic photo"
VIDEO_PROMPT = "A huge whale breaches out of a misty arctic sea right beside a small red kayak, water cascading off its body in slow motion while the kayaker freezes in awe. Low angle at the waterline, camera tilting up with the whale. Sound: deep whale call, crashing water, the kayak creaking."


def generate(kind, body):
    r = requests.post(f"{API}/{kind}/generate", json=body, headers=HEADERS, timeout=60)
    r.raise_for_status()
    gen_id = r.json()["data"]["id"]
    while True:
        s = requests.get(f"{API}/generations/{gen_id}/status", headers=HEADERS, timeout=60)
        s.raise_for_status()
        data = s.json()["data"]
        if data["status"] == "completed":
            return data
        if data["status"] == "failed":
            sys.exit(f"generation {gen_id} failed")
        time.sleep(5)


frame = generate("image", {"model": "imagineart-2.0", "input": {"prompt": FRAME_PROMPT, "aspect_ratio": "16:9"}})
frame_url = frame["images"][0]["url"]
print("start frame:", frame_url)

clip = generate("video", {"model": "kling-4.0", "input": {"image_url": frame_url, "prompt": VIDEO_PROMPT, "duration": "5", "resolution": "720p"}})
print("video:", clip["videos"][0]["url"])
