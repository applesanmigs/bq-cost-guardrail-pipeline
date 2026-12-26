# BigQuery Benchmarks

Dry-run estimates against `bigquery-public-data.stackoverflow.posts_questions` (December 2026).

| Query | Columns | Filter | Bytes Processed |
| --- | --- | --- | --- |
| Query A | `id`, `title`, `tags`, `creation_date`, `score` | None | 2.32 GB |
| Query B | `id`, `tags`, `creation_date`, `score` | `creation_date` (January 2022) | 1.10 GB |

Note: Dropping `title` cut the scan roughly in half; the `creation_date` filter had no impact since the table isn't partitioned.