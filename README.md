# servasec-test-targets

Vulnerable application files used to generate real scanner fixtures for `servasec` parser unit tests.

## What's here

| File | Scanner(s) |
|------|-----------|
| `Dockerfile` | grype, trivy (container image) |
| `app.py` | bandit, semgrep |
| `app.go` | gosec |
| `main.tf` | checkov, tfsec |
| `deployment.yaml` | trivy-iac, kube-bench |
| `package-lock.json` | osv-scanner, npm audit |
| `requirements.txt` | osv-scanner |
| `.env` | gitleaks, trufflehog |
| `config.json` | gitleaks, trufflehog |

All versions are intentionally outdated with known CVEs. Do NOT update them.

## Usage

From `servasec/test/`:

```bash
make all              # build target image + scanner image + run all scanners
make update-fixtures  # copy reports to backend/parsers/testdata/
```
