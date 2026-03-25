# Interview Transcript Skill Analyser

A Rails application that helps interviewers and hiring managers identify where specific skills are discussed within a job interview transcript, and whether each mention carries a positive or negative sentiment.

## Purpose

Given a transcript of a job interview and a list of skills being evaluated, this app:

- Highlights the portions of the transcript where each skill is mentioned
- Marks whether each mention reflects the candidate positively or negatively
- Provides a clear, at-a-glance summary of skill coverage across the interview

## Tech Stack

- **Ruby** 3.3.6
- **Rails** 8.0
- **SQLite** (development & test)
- **Tailwind CSS** via `tailwindcss-rails`
- **Hotwire** (Turbo + Stimulus)

## Dependencies

| Gem | Purpose |
|-----|---------|
| `rails` 8.0 | Web framework |
| `sqlite3` | Database (development & test) |
| `tailwindcss-rails` | Utility-first CSS via the Tailwind CLI |
| `turbo-rails` | Hotwire Turbo — fast page navigation & frames |
| `stimulus-rails` | Hotwire Stimulus — lightweight JS controllers |
| `ruby-openai` | OpenAI-compatible client used to call the GitHub Models API for transcript analysis |
| `webmock` *(test)* | Stubs outbound HTTP requests in the test suite |

### GitHub Token (required for transcript analysis)

The LLM analysis feature calls the [GitHub Models API](https://github.com/marketplace/models). You must add a GitHub Personal Access Token (PAT) with the `models:read` scope to the app's encrypted credentials:

```bash
bin/rails credentials:edit
```

Add the following key:

```yaml
github_token: <your-github-pat>
```

The token is read at runtime from `Rails.application.credentials.github_token`. Without it, the "Analyse Transcript" action will return an API authentication error.

## Getting Started

### Prerequisites

- Ruby 3.3.6 (see `.ruby-version`)
- Bundler

### Setup

```bash
bundle install
bin/rails db:create db:migrate
bin/dev
```

### Running Tests

```bash
bin/rails test
```
