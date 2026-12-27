# schulportal-telegram-bot

Telegram Bot for Maciej (best brother whom one can wish to have 😁).

Schulportal is a collaboration platform used by many schools in Hessia, Germany.
This bot should ease the access to the portal and expose features like "Vertretungsplan" or undone homework reminders.

Bot is registered as [t.me/SchulportalBot](http://t.me/SchulportalBot).

In production the bot receives Telegram's updates through a webhook (`src/webhook.py`); opening its address in a browser leads to [t.me/SchulportalBot](https://t.me/SchulportalBot) (`TELEGRAM_BOT_URL`).

## Dependencies

`requirements.in` names the packages the bot imports itself; `requirements.txt` is compiled from it by [pip-tools](https://pip-tools.readthedocs.io/)' `pip-compile`, with every package (theirs too) at an exact version and with its hashes. The image and CI install exactly that (`--require-hashes --no-deps`), and CI fails when `requirements.txt` no longer matches `requirements.in`. To add, remove or update a dependency, edit `requirements.in` and compile again with Python 3.15 (the image's) and the pip-tools CI pins (`.forgejo/workflows/test.yml`):

```bash
python3.15 -m venv /tmp/pip-tools && /tmp/pip-tools/bin/pip install pip==26.3 pip-tools==7.7.0
/tmp/pip-tools/bin/pip-compile --generate-hashes --strip-extras --allow-unsafe --output-file=requirements.txt requirements.in
```

pip-compile keeps the versions already in `requirements.txt`; `--upgrade-package <name>` raises one (with what it needs), `--upgrade` all. Commit both files. Renovate does the same in its pull requests (its `pip-compile` manager).
