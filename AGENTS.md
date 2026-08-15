# AGENTS.md

## Project Overview

Rails 8.1 API-only application for managing to-do tasks. Uses SQLite for the
database and follows standard Rails conventions.

## Commands

- Run the server: `bin/rails server`
- Run the test suite: `bin/rails test`
- Run a single test file: `bin/rails test test/models/task_test.rb`
- Lint: `bin/rubocop`
- Security checks: `bin/brakeman`, `bin/bundler-audit`
- Database setup: `bin/rails db:prepare`

## Code Style

- Follow Omakase Ruby styling (inherited from `rubocop-rails-omakase` via `.rubocop.yml`)
- API-only Rails app; JSON responses, no views for data
- Do not add comments unless asked

## Architecture

- Models in `app/models/` (e.g. `Task` with title validation)
- Controllers in `app/controllers/` (e.g. `TasksController` for CRUD API)
- Tests use Minitest in `test/models/` and `test/controllers/`
- Fixtures live in `test/fixtures/`

## Git Workflow

- Commits use Conventional Commits, e.g. `feat:`, `fix:`, `chore:`, `refactor:`
- Push directly to `main` (no GitHub workflow/CI configured)