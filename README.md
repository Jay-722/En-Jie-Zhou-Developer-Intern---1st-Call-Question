En-Jie Zhou: Developer Intern - 1st Call Question 

## How to Run

1. Install dependencies:
```bash
   bundle install
```

2. Run all tests:
```bash
   bundle exec rspec
```

## Project Structure

- `spec/support/github_client.rb` — Encapsulates all HTTP request logic using Faraday
- `spec/repos/repo_spec.rb` — Test cases for the `/repos` endpoint
- `spec/spec_helper.rb` — RSpec configuration

## Assumptions & Limitations

- Uses GitHub's unauthenticated public API (rate limit: 60 requests/hour per IP)
- Only covers the `GET /repos/:owner/:repo` endpoint
- No OAuth or authentication implemented (per requirements)
```

---

