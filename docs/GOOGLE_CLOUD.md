# Google Cloud backend

This deployment targets project `wojticore-dev`, region `europe-west1`, and the `wojticore` Artifact Registry repository. Cloud Run accesses GCS through ADC using its attached service account; no Google service-account JSON key is used.

## Resources and identities

| Resource | Name | Access |
|---|---|---|
| Cloud Run service | `wojticore-desktop-backend` | Public read-only release API |
| Artifact Registry | `wojticore` (`europe-west1`) | Build identity: `roles/artifactregistry.writer`; Cloud Run pulls images |
| Release bucket | `wojticore-desktop-releases-dev-952788006008` | Public object reads; object versioning enabled |
| Runtime identity | `desktop-runtime@wojticore-dev.iam.gserviceaccount.com` | Bucket `roles/storage.objectViewer`; Secret Manager accessor on `DOPPLER_DESKTOP_TOKEN` |
| Build/deploy identity | `desktop-build@wojticore-dev.iam.gserviceaccount.com` | `roles/cloudbuild.builds.builder`, `roles/run.admin`, `roles/logging.logWriter`, `roles/serviceusage.serviceUsageConsumer`; Artifact Registry writer; service-account user on runtime identity |

Cloud Build uses Cloud Logging only. Its GitHub 2nd-generation host connection must be installed and linked to `wmatewski/wojticore-desktop` in `europe-west1`. The trigger is `wojticore-desktop-backend-main`, matches `main`, and includes only `backend/**` and `cloudbuild/**`.

## Cloud Build GitHub connection

Cloud Build requires a one-time GitHub App authorization and installation. Start the connection from a signed-in Google Cloud CLI:

```sh
gcloud builds connections create github wojticore-github \
  --project=wojticore-dev --region=europe-west1
```

Open the authorization URL printed by the CLI, authorize the Cloud Build GitHub App, and install it for `wmatewski/wojticore-desktop`. This grants the app repository access; review its requested access before approving. After installation, verify `installationState: COMPLETE`, then link the repository:

```sh
gcloud builds repositories create wojticore-desktop \
  --remote-uri=https://github.com/wmatewski/wojticore-desktop.git \
  --connection=wojticore-github --region=europe-west1 \
  --project=wojticore-dev
```

The deploy trigger uses `cloudbuild/production.yaml`, and its included file filter is `backend/**,cloudbuild/**`. The config builds the backend container, pushes the commit-SHA image to Artifact Registry, deploys Cloud Run with the runtime identity, and verifies `/health`.

## Doppler secrets

`DOPPLER_DESKTOP_TOKEN` is already in Secret Manager and is referenced by Cloud Run at startup. Runtime access is scoped to that secret.

The Doppler project/config must contain:

| Secret | Purpose |
|---|---|
| `RELEASES_BUCKET` | Public release bucket name; the backend allowlists this value only |

Do not put a Google Cloud JSON key in Doppler. The current API reads only public release manifests from GCS and does not require another application secret. Keep the service token read-only and scoped to the config containing `RELEASES_BUCKET`.

## GitHub Actions variables and environment

The protected `prd` environment must provide these variables to its deployment jobs:

| Variable | Value |
|---|---|
| `GCP_WIF_PROVIDER` | `projects/952788006008/locations/global/workloadIdentityPools/github-actions/providers/github` |
| `DEPLOY_FRONTEND` | Set to `true` only after Cloudflare credentials and the Worker are configured |
| `CLOUDFLARE_ACCOUNT_ID` | Cloudflare account ID, if frontend deployment is enabled |

`CF_API_TOKEN` is optional until Cloudflare frontend deployment is enabled; scope it to deploy the `wojticore-desktop` Worker only.

## Verification and recovery

- Cloud Build publishes a source-commit SHA image and deploys only after backend or Cloud Build config changes.
- Confirm Cloud Run uses the runtime identity, bucket name, and `DOPPLER_DESKTOP_TOKEN` secret reference.
- Confirm anonymous users can download release objects but cannot upload.
- Bucket versioning allows restoring older `channels/<channel>/<architecture>/latest.json` generations.
- Cloud Run `/health` does not require GCS; release endpoints return `503` if GCS is unavailable.
