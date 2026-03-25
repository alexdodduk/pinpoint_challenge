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
