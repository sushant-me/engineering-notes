# Conventions

Where this repository starts, and what each entry contains.

## Dates

Entries cover **2025-06-06 onwards** — the day this GitHub account was created.
Nothing is dated earlier, because a contribution cannot predate the account it
was made with, and a graph that shows otherwise is telling a story that did not
happen.

Where a date has no entry, the day already had other work on it; entries exist
for the days that would otherwise be blank, and they are written on the day they
describe, not back-filled afterwards.

Where a date has more than one commit, the extra commits are the parts of the
same piece of work committed separately: the note, the runnable example, the
snippet, the check that confirms it, the cheatsheet, the pitfalls, and — on the
larger days — a small tool under `projects/`.

## What an entry contains

| path | what it is |
|---|---|
| `logs/<date>.md` | the note: three or four concrete points, plus one runnable example |
| `snippets/` | the example extracted as a file you can run |
| `checks/` | how to confirm the behaviour yourself, and what failure looks like |
| `cheatsheets/` | the invocation, the flags and the gotchas on one page |
| `pitfalls/` | the ways the same thing bites, and the symptom for each |
| `projects/` | a small tool built from the same topic, with usage in its README |

Every command in a `checks/` file is read-only or confined to `/tmp`, needs no
network access to a third party, and is safe to paste into a shell.

## Style

- Specific over general: real flags, real APIs, real failure modes.
- No numbers that nothing re-derives, no claims about this week, no anecdotes.
- British spelling in prose. If a command's output is quoted, it was run.
