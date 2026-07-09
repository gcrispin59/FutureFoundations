# Publishing Plan: The 14th Lever

Distribution for FutureFoundationsPAC.org — full episodes on YouTube (~14 min) and vertical snippets on TikTok, YouTube Shorts, and Facebook Reels.

## Deliverables

| Type | Spec | Destination |
|------|------|-------------|
| Master archive | ProRes or high-bitrate H.264 + WAV stems | `03-masters/` (large files may live in `S:/AI Artifacts/media-archive/`) |
| Full episode | ~14:00, 16:9, 1080p | YouTube |
| Snippet | 30–90s, 9:16, burned-in captions | TikTok, YouTube Shorts, Facebook Reels |
| Episode hub | Embed + transcript + disclaimer | `futurefoundationspac.org/shows/the-14th-lever/` |

## Environment

- Virtual env: `S:/venvs/ffpac-media-publish`
- Config: `S:/projects/FutureFoundations/.env` (gitignored; never commit secrets)
- Archive root env var: `MEDIA_ARCHIVE_ROOT`

## Launch schedule (per episode)

| Day | Action |
|-----|--------|
| D-7 | 30s teaser snippet on all short-form platforms |
| D-3 | 60s hook snippet |
| D0 | Full YouTube episode (morning ET) |
| D0 +2h | 60s snippet with link to full episode |
| D+7 | Next episode teaser |

## Compliance

Every video and page must include:

- Alternative history / dramatization disclaimer
- PAC disclosure when donation CTAs appear
- Licensed or original music and B-roll (log in `07-licenses/`)
