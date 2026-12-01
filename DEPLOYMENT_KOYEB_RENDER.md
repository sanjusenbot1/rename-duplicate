# Deployment guide — Koyeb and Render

## Important: source preservation

The original bot source files, including `Dockerfile`, `start.sh`, `update.py`,
configuration, scanning, duplicate-detection, database, and Telegram modules,
are included unchanged. This package adds only deployment documentation and
a Render Blueprint file.

## Required environment variables

Set these in your hosting dashboard. Do not commit secrets to GitHub.

| Variable | Required | Value |
|---|---:|---|
| `BOT_TOKEN` | Yes | Telegram bot token from BotFather |
| `OWNER_ID` | Yes | Your numeric Telegram user ID |
| `TELEGRAM_API` | Yes | Telegram API ID from my.telegram.org |
| `TELEGRAM_HASH` | Yes | Telegram API hash from my.telegram.org |
| `DATABASE_URL` | Yes | MongoDB connection URI, e.g. `mongodb+srv://...` |

Optional variables supported by the existing code include `BASE_URL`,
`UPSTREAM_REPO`, `UPSTREAM_BRANCH`, `UPDATE_PKGS`, `HELPER_TOKENS`,
`USER_SESSION_STRING`, and other settings defined in `bot/core/config_manager.py`.

Keep MongoDB network access configured to allow connections from your host.
Use a persistent MongoDB database; the host's local filesystem should not be
treated as permanent storage.

## Koyeb deployment

1. Push this folder (the contents of `rename-duplicate/`) to a GitHub repository.
2. In Koyeb, create an App and choose **Deploy from GitHub**.
3. Select the repository and choose **Dockerfile** as the build method.
4. Set the Dockerfile path to `./Dockerfile` and the build context to the repository root.
5. Add the required environment variables listed above.
6. Deploy. The existing startup command (`bash start.sh`) launches the bot and
   the built-in web server when the platform supplies `PORT`.

Use an always-on instance suitable for a continuously running Telegram bot.
Do not run multiple replicas of the same bot token unless the bot's polling
architecture has explicitly been designed for that.

## Render deployment

1. Push this folder (the contents of `rename-duplicate/`) to GitHub.
2. In Render, choose **New + → Blueprint** and select the repository.
3. Render reads `render.yaml`. Add the required secret values when prompted.
4. Deploy the service.

This is configured as a Docker **Web Service** because the existing application
starts its web server on the platform-provided `PORT`. Use a paid, always-on
instance for continuous bot operation; free web services may sleep and interrupt
the bot.

## Notes

- The archive does not contain a `requirements.txt`. The existing Dockerfile
  uses the upstream base image `thezake/thezake:main`, and the original startup
  script runs `update.py`. This deployment package deliberately does not invent
  or add dependencies, replace the base image, or alter startup behavior.
- If the upstream base image becomes unavailable or incompatible, the original
  project will need its own verified dependency lock/requirements file before
  it can be rebuilt independently.
- Never share your `BOT_TOKEN`, `TELEGRAM_HASH`, or MongoDB URI publicly.
