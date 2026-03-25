# Copilot / Agent Context

This file gives AI coding assistants the context they need to contribute effectively to this project.

## What This App Does

Interview Transcript Skill Analyser — a Rails app that, given a job interview transcript and a list of skills under evaluation, identifies *where* each skill is mentioned in the transcript and whether each mention is *positive* or *negative*.

## Tech Stack

| Layer | Choice |
|---|---|
| Language | Ruby 3.3.6 |
| Framework | Rails 8.0 |
| Database | SQLite (dev + test) |
| CSS | Tailwind CSS (`tailwindcss-rails`) |
| JS | Hotwire — Turbo + Stimulus via import maps |
| Testing | Minitest (Rails default) |

## Development Setup

```bash
bundle install
bin/rails db:create db:migrate
bin/dev          # starts Rails + Tailwind watcher via Foreman
```

## Running Tests

```bash
bin/rails test
```

Always run tests after making changes. Do not introduce new test frameworks.

## Conventions

- Follow standard Rails MVC conventions.
- Use Tailwind utility classes for styling; avoid writing custom CSS unless necessary.
- Prefer Turbo Frames / Turbo Streams for interactivity over custom JavaScript.
- Keep commits small and atomic — one logical change per commit.
- Write tests for all new models, controllers, and any non-trivial service objects.
- Do not add gems without a clear justification.

## Key Domain Concepts

- **Transcript** — the raw text of a job interview.
- **Skill** — a capability being evaluated (e.g. "communication", "problem solving").
- **Mention** — a passage in the transcript where a skill is discussed, tagged as `positive` or `negative`.
