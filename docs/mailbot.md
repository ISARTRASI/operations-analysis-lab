# MailBot: email workflow controlled from Telegram

**Python · python-telegram-bot · JSON configuration · PyInstaller packaging**

MailBot was a Python prototype for managing an email workflow from a Telegram bot. The operator could work from a menu instead of editing configuration files for every change.

| Area | Prototype workflow |
| --- | --- |
| Setup | Configure sender accounts, recipients and the message subject. |
| Operator controls | Run a test, start or stop the workflow, and check status from Telegram. |
| Feedback | Surface progress and counters in the bot and keep a local log for troubleshooting. |
| Packaging | Document macOS launch and prepare a Windows build script with PyInstaller. |

## What this page does and does not show

This write-up documents a past prototype and its operator workflow. It does not include the application source, a built executable, live delivery metrics or proof of a production rollout. No account credentials, recipient lists, messages, personal identifiers or operational logs are published.

A public demo should use synthetic recipients and a local test mail server, so the controls can be demonstrated without sending real email.
