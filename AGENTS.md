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

**Always ensure the full test suite passes (`bin/rails test`) before making a commit. Do not commit code that leaves tests failing.**

## Using Rails Generators

Always use Rails generators to create models, migrations, controllers, and tests — never create these files manually. This ensures correct file placement, naming conventions, and that companion files (tests, fixtures) are created automatically.

```bash
# Model + migration
bin/rails generate model Skill description:text role:references

# Migration only
bin/rails generate migration AddStatusToInterviews status:string

# Controller (use namespaced path for sub-controllers)
bin/rails generate controller Roles::Skills index new create edit update destroy show

# Run migrations after generating them
bin/rails db:migrate
```

Never edit the schema directly — always go through migrations.

## Conventions

- Follow standard Rails MVC conventions.
- Read and follow **`STYLE.md`** for detailed coding style: conditionals, method ordering, invocation order, visibility modifiers, bang methods, and more.
- Use Tailwind utility classes for styling; avoid writing custom CSS unless necessary.
- Prefer Turbo Frames / Turbo Streams for interactivity over custom JavaScript.
- Keep commits small and atomic — one logical change per commit.
- Write tests for all new models, controllers, and any non-trivial service objects.
- Do not add gems without a clear justification.

### Models

- Extract distinct areas of behaviour into **concerns** (`app/models/concerns/`) rather than letting models grow large. Each concern should encapsulate one coherent responsibility (e.g. `Transcript::Analysable`, `Skill::Scoreable`).
- Name concerns after the behaviour they provide, not the model they live in.
- **Prefer rich domain models over service objects.** Follow the "Vanilla Rails is Plenty" principle: controllers call methods on models directly. Do not create service objects, interactors, or command objects for controller actions. Instead, move logic into the model (via a concern if needed) and expose an intention-revealing method (e.g. `transcript.analyse`, `card.close`).
  - ✅ `@transcript.analyse` — rich model method
  - ❌ `TranscriptAnalysisService.new(@transcript).call` — unnecessary service layer
- **Bang methods (`!`) only when a non-bang counterpart exists.** Do not use `!` to flag destructive or important actions — use it only to mark the raising variant of a method that also exists without `!` (following Ruby/Rails convention). See `STYLE.md` for full details.

### Controllers

- Use **sub-controllers** (namespaced under the parent resource) for actions that operate on a nested resource or a distinct slice of behaviour, rather than adding extra actions to an existing controller.
  - Example: skill mentions live at `Transcripts::MentionsController`, not as custom actions on `TranscriptsController`.
- Keep controllers thin — move business logic into models, concerns, or service objects.

## Key Domain Concepts

- **Transcript** — the raw text of a job interview.
- **Skill** — a capability being evaluated (e.g. "communication", "problem solving").
- **Mention** — a passage in the transcript where a skill is discussed, tagged as `positive` or `negative`.
