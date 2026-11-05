---
name: wispr-live
description: Read the Wispr Flow notetaker's live transcript while a meeting is still being recorded. Use when the user is in a meeting and asks what was just said or what they are saying, wants live help (questions to ask, alarms, translation), or says "follow the meeting", "live transcript" or "notetaker". The Wispr MCP tools only see a meeting after the recording stops; this works during it.
---

# Wispr Flow live transcript

## The two commands you need

```sh
wispr-live --once --since 5m     # "what did they just say?"
wispr-live --once                # the meeting so far
```

**From a Bash tool, always pass `--once`.** Without it the command follows the
meeting and never exits, so the call hangs until its timeout and returns nothing.

Other options: `--since 90s`, `--since 12:34` (from 12:34 into the recording;
use the last `[m:ss]` you saw to get only what came after it), and a meeting id
or its first characters (`wispr-live 4df2 --once`). `wispr-live --help` lists all.

## Check the header first

The first line (stderr with `--once`) says which meeting and its state:

```
== <meeting-id> · recording · started 11-05 16:40 · last line 17:05:02 ==
== <meeting-id> · ended 14:44 · started 11-05 13:32 · last line 14:44:24 ==
```

- `recording`: answer from it.
- `ended …` or `not recording`: tell the user nothing is recording now, and do
  not answer from that older meeting as if it were live. If they mean another
  meeting, ask which one. Once a recording has stopped, Wispr's refined
  transcript arrives later and the Wispr MCP tools are the better source.

## Reading the lines

`[m:ss] speaker: text`. `m:ss` is time into the recording and keeps counting past
60 (`62:46`).

- `mic 1`, `mic 2`, …: voices on this computer's microphone. Usually one is the
  user, but people in the same room show up here too, and Wispr sometimes splits
  one person into two mic voices. Do not assume every mic line is the user.
- `1001`, `1002`, …: voices from the call. The name after the number is Wispr's
  guess from the calendar: it is missing for the first lines and often wrong.
  The number is steadier than the name; judge by number and content. A number
  is not one person: the call arrives as one mixed stream, Wispr has never used
  more than three call voices (1001 to 1003), and one number often holds several
  people (and one person can be split across two).
- If the user tells you who a voice is, use that for the rest of the
  conversation. Never write that mapping, or any participant's name, into this
  skill, the script or memory.
- The text is in the language spoken (often Japanese) and is the raw live
  version: names and terms are misheard. Do not repeat a misheard name as fact,
  and do not "correct" what someone said from your own memory. The refined Wispr
  transcript or a Teams transcript stays the record.
- `-- recording paused at 14:44 --` means the recording stopped.
- `!! …` lines mean Wispr's file format may have changed: tell the user.

## Lag

A sentence reaches the file about 6 seconds after the speaker stops; words still
being spoken are never there. If the user asks about something said a moment
ago and it is missing, wait about 10 seconds and run again.

## Following live (Claude Code only, when the user asks)

Start the Monitor tool with `wispr-live --new --every 60` and `timeout_ms`
1800000 (its maximum); re-arm when it expires until the user says the meeting is
over. Never run it from Monitor without `--every`: every sentence would become a
notification and the monitor gets stopped as noisy.

- The first notification is just the header.
- Each batch is one agent turn and costs usage: 60 s over an hour is up to 60
  turns. Use `--every 120` if the user only wants alarms.
- Speak up only when it is worth it: a question the user should ask, a wrong
  statement, an action item for the user, a term to explain. Otherwise stay quiet.
- When a batch shows `-- recording paused … --`, or the user says the meeting is
  over, stop the monitor (TaskStop).

Codex has no push events: use `--once` when asked.

## Setup and limits

- `command not found`: run `install.sh` in this skill's folder (it links
  `~/.local/bin/wispr-live`). Needs macOS, the Wispr Flow desktop app and `jq`.
- Read-only: never write to or delete anything in the Wispr Flow folder.
- Wispr's internal format, not a public API; an app update may break it.
- Meeting transcripts are confidential: keep them inside the project they belong
  to, and follow that project's rules on what may be saved.
