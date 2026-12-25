# GCP Terraform VM + Bucket (CI/CD)

Provisions a Compute Engine VM and a Cloud Storage bucket using Terraform,
deployed by GitHub Actions. Authentication is keyless: the pipeline uses
Workload Identity Federation (OIDC), so no service account keys are stored.