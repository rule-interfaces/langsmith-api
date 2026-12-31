# Notice

`langsmith-platform-openapi.json` in this folder is LangChain's description of the LangSmith API, copied unchanged
from https://github.com/langchain-ai/docs, where it is `src/langsmith/langsmith-platform-openapi.json` on `main`.
The weekly update (`.github/workflows/update.yml`) copies it again, from the addresses in `source.json`, so the history of the file says when its copy was made.
It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged from `LICENSE` there; the update
stops when that text changes.

## Corrections

The generator reads the description with the corrections of `profile.json`. The first column says what they change.

| Correction | Source |
|---|---|
| the CSV download of a dataset is bytes of type `text/csv`, and its JSON lines and OpenAI fine-tuning downloads are bytes, not JSON | the names of these calls; `read_dataset_openai_finetuning` of https://github.com/langchain-ai/langsmith-sdk at commit `290f06a628dffb2ca690e389dc48b629f5623312` reads one JSON value to a line |
| the server-sent events of the thread, trace and sandbox streams are read as a name and its data, not as one text | the descriptions of these operations in the file; `python/langsmith/sandbox/_sse_execute.py` of the same SDK commit |
| the streams of the sandbox commands end with `exit` or `ack_required`, and those of the three queries with `end` | the same SDK file, and the schema `shared.SSEEvent` of the file |
| 40 replies that hold a page are lists (`x-lists`) | their schemas in the file |
| five replies, among them those of the run ingestion calls, are maps of texts | their schemas in the file, which state each value as a text that is also an object, which no value can be |

The profile also names calls, steps and types: a `POST` that acts (query, search, validate, clone and the like) is
called as the function of its path, a `POST` that reads one chart is `get`, a step before a value is singular, and
a type drops the word `Schema` where the shorter name is free. The calls stand under `v1` and `v2`: the `/api` that
begins most paths is left out of their names, not of their addresses.
