Task 1

- Used PostgreSQL because it was the easiest environment to set up locally. I have more experience with BigQuery and Databricks.

- The sample data is intentionally minimal and focuses on demonstrating the SCD Type 2 logic rather than covering every possible status transition.

Task 2

- The task mentions GDPR, but only email needs to be protected. I assumed the remaining fields (first_name, last_name, phone) can be stored unchanged.

- The task provides an S3 path, but no bucket access, credentials, or sample file, so the implementation was not tested end-to-end.

- The solution focuses on the processing logic: reading a file from S3, encrypting emails in batches, and saving the result back to S3.

- The encryption key is shown as a placeholder. I assumed that the same encryption key can be used later to restore the original email value.
