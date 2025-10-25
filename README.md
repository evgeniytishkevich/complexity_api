# Word Complexity Score API

## Overview
Asynchronous API that calculates a "complexity score" for a list of words using a third-party dictionary API, analyzing synonyms and antonyms. Built with **Ruby on Rails**, **ActiveJob**, **Redis**, and documented via **RSwag/OpenAPI**.

---

## Features
- Async job processing with **job_id** tracking
- Integration with [Dictionary API](https://api.dictionaryapi.dev)
- Redis storage for job status and results
- Swagger/OpenAPI documentation
- Error handling and logging

---

## API Endpoints

### POST `/api/v1/complexity-score`
- Accepts JSON array of words: `["happy", "joyful", "sad", "angry"]`
- Returns `job_id`:

```json
{ "job_id": "abc123" }
````

### GET `/api/v1/complexity-score/:job_id`

* Returns status and result:

```json
// pending
{ "status": "pending" }

// in progress
{ "status": "in_progress" }

// completed
{
  "status": "completed",
  "result": { "happy": 3.5, "joyful": 4.0, "sad": 2.8, "angry": 3.2 }
}

// not found
{ "error": "Job not found" }
```

---

## Processing Logic

For each word:

1. Fetch definitions from Dictionary API.
2. Extract synonyms and antonyms.
3. Compute complexity score:

```
score = (synonyms + antonyms) / definitions
```

---

## Project Structure

```
app/
 - controllers/api/v1/complexity_scores_controller.rb
 - jobs/complexity_score_job.rb
 - services/job_status_service.rb
 - services/word_complexity_calculator.rb
config/routes.rb
spec/integration/complexity_scores_spec.rb
```

---

## Testing

```bash
bundle exec rspec
```

Swagger UI: `http://localhost:3000/api-docs`

---
