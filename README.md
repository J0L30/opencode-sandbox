# OpenCode on Red Hat OpenShift Developer Sandbox

Run the OpenCode coding agent on a free OpenShift Developer Sandbox cluster, connected to FreeLLMAPI (your own OpenAI-compatible router, hosted on Railway).

## What is here

- `Dockerfile` builds the official OpenCode image `ghcr.io/anomalyco/opencode` as a non-root user, so the OpenShift Sandbox can start it. It adds git, curl and ssh.
- `opencode.json` tells OpenCode to use FreeLLMAPI as its model provider. It sends the model name `auto`.

## Before you deploy

Open `opencode.json` and replace `https://REPLACE-WITH-YOUR-RAILWAY-URL/v1` with your real Railway URL, for example `https://freellmapi-production.up.railway.app/v1`. The address must end in `/v1`.

## Deploy on sandbox.redhat.com

1. Sign in at https://sandbox.redhat.com with a free Red Hat account and open the Developer Sandbox console.
2. Set the view to Developer. Open the Add menu and pick Import from Git.
3. Git repo URL: `https://github.com/J0L30/opencode-sandbox`
4. Choose Dockerfile as the build strategy, if it is not picked already.
5. Deployment port: `4096`. Leave Create a route checked.
6. Under Environment variables, add:
   - `OPENCODE_PASSWORD` = a long random secret. This is the login for the web page.
   - `FREELLM_API_KEY` = your FreeLLMAPI unified key (starts with `freellmapi-`).
7. Create. Wait for the build and the pod to start green.
8. Open the route URL from Topology. Your browser asks for basic auth: user `opencode`, password = `OPENCODE_PASSWORD`.

## Test FreeLLMAPI first

From any machine with curl:

    curl https://YOUR-RAILWAY-URL/v1/models -H "Authorization: Bearer $FREELLM_API_KEY"

If that returns a model list, OpenCode will work with the same URL and key.

## Notes

- The sandbox is free for 30 days. Its cluster is shared and has small CPU and memory quotas.
- The pod has no persistent volume by default. Sessions are lost when the pod restarts. You can add a PVC from the Developer Sandbox console if your plan allows it.
- Do not commit a real key to this repo. Use environment variables or a Secret.
- Keep the route private if you can. Anyone with the password can run commands in the pod.
