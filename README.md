# OpenCode on Red Hat OpenShift Developer Sandbox

Run the OpenCode coding agent on a free OpenShift Developer Sandbox cluster, with your own LLM provider key.

## What is here

`Dockerfile` builds the official OpenCode image `ghcr.io/anomalyco/opencode` with one change: it runs as a non-root user, so the OpenShift Sandbox can start it. It also adds git, curl and ssh.

## Deploy on sandbox.redhat.com

1. Sign in at https://sandbox.redhat.com with a free Red Hat account and open the Developer Sandbox console.
2. Set the view to Developer. Open the Add menu and pick Import from Git.
3. Git repo URL: `https://github.com/J0L30/opencode-sandbox`
4. Choose Dockerfile as the build strategy, if it is not picked already.
5. Deployment port: `4096`. Leave Create a route checked.
6. Under Environment variables, add:
   - `OPENCODE_PASSWORD` = a long random secret. This is the login for the web page.
   - your provider key, for example `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY` or `OPENAI_API_KEY`.
7. Create. Wait for the build and the pod to start green.
8. Open the route URL from Topology. Your browser asks for basic auth: user `opencode`, password = `OPENCODE_PASSWORD`.

## Notes

- The sandbox is free for 30 days. Its cluster is shared and has small CPU and memory quotas. A build with this base image is around 200 MB, so it can take a few minutes.
- The pod has no persistent volume by default. Sessions are lost when the pod restarts. You can add a PVC from the Developer Sandbox console if your plan allows it.
- Do not commit a provider key to this repo. Use environment variables or a Secret.
- Keep the route private if you can. Anyone with the password can run commands in the pod.
