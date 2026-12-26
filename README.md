# BigQuery Cost-Guardrail Pipeline

A ₱0-cost, Terraform-provisioned data platform pipeline built on the Google Cloud BigQuery sandbox. Demonstrates date partitioning, clustering, dry-run byte estimation, and automated data quality checks using public Stack Overflow data (`bigquery-public-data.stackoverflow.posts_questions`).

## Architecture & Goals
- **Infrastructure as Code:** 100% Terraform (local Docker provider sandbox first, then GCP BigQuery sandbox).
- **Cost Guardrails:** Strictly within BigQuery sandbox limits (no billing card attached: 10 GiB active storage, 1 TiB/month query processing, 60-day table expiration).
- **Benchmarking:** Compares bytes scanned on unpartitioned vs. partitioned/clustered tables.

## Local Environment
- WSL2 (Ubuntu) capped at 12 GB RAM / 6 threads
- Docker Engine, Python 3, Terraform CLI, Git, Make