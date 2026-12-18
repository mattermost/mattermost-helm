# Mattermost Helm Charts

[![Release](https://github.com/mattermost/mattermost-helm/actions/workflows/release.yml/badge.svg)](https://github.com/mattermost/mattermost-helm/actions/workflows/release.yml)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/mattermost)](https://artifacthub.io/packages/search?repo=mattermost)

[Mattermost](https://mattermost.com) is an open-core, self-hosted collaboration platform offering chat, workflow automation, voice calling, screen sharing, and AI integration. This repository contains the official [Helm](https://helm.sh) charts maintained by Mattermost for deploying Mattermost Server and its companion services on Kubernetes.

Useful resources:

- [Deploy Mattermost on Kubernetes](https://docs.mattermost.com/install/install-kubernetes.html) — Official Kubernetes and Helm installation guide.
- [Product documentation](https://docs.mattermost.com/) — Learn how to configure, operate, and scale Mattermost.
- [Developer documentation](https://developers.mattermost.com/) — Build integrations, plugins, and contribute to Mattermost.

## Table of Contents

- [Charts](#charts)
  - [Official Mattermost Server Charts](#official-mattermost-server-charts)
  - [Companion Charts](#companion-charts)
  - [Deprecated Charts](#deprecated-charts)
- [Getting Started](#getting-started)
- [Local Development](#local-development)
- [Contributing](#contributing)
- [Security Bulletins](#security-bulletins)
- [License](#license)

## Charts

### Official Mattermost Server Charts

Mattermost provides two official Helm charts for deploying Mattermost Server on Kubernetes. Choose the chart that matches your cluster's RBAC and operational model:

| Chart | Scope & RBAC | When to use |
|---|---|---|
| [`mattermost-operator`](charts/mattermost-operator/) | Cluster-scoped (`ClusterRole`, `ClusterRoleBinding`, CRDs) | Recommended for full lifecycle automation, rolling upgrades, and managing installations declaratively via `Mattermost` custom resources. |
| [`mattermost`](charts/mattermost/) | Namespace-scoped (no `ClusterRole`, no CRDs) | Recommended for environments with restricted RBAC or teams that prefer a direct, non-operator Helm deployment backed by external PostgreSQL and S3-compatible file storage. |

### Companion Charts

These standalone charts deploy optional services that extend existing Mattermost deployments (both operator-based and non-operator):

| Chart | Description |
|---|---|
| [`mattermost-rtcd`](charts/mattermost-rtcd/) | Deploys the Mattermost Calls RTCD media server for scaling voice calls and screen sharing. |
| [`mattermost-calls-offloader`](charts/mattermost-calls-offloader/) | Deploys the Mattermost Calls Offloader service for recording and transcribing calls via Kubernetes Jobs. |
| [`mattermost-push-proxy`](charts/mattermost-push-proxy/) | Deploys a self-hosted Mattermost Push Notification Service (MPNS) proxy for mobile push notifications. |

### Deprecated Charts

The following legacy charts are deprecated and scheduled for removal in a future release. Existing deployments should plan their migration to the replacements listed below:

| Chart | Status | Migration Path |
|---|---|---|
| [`mattermost-enterprise-edition`](charts/mattermost-enterprise-edition/) | Deprecated | Migrate to [`mattermost`](charts/mattermost/) (namespace-scoped) or [`mattermost-operator`](charts/mattermost-operator/) (cluster-scoped). |
| [`mattermost-team-edition`](charts/mattermost-team-edition/) | Deprecated | Migrate to [`mattermost`](charts/mattermost/) (namespace-scoped) or [`mattermost-operator`](charts/mattermost-operator/) (cluster-scoped). |
| [`focalboard`](charts/focalboard/) | Deprecated | Use the Mattermost Boards plugin on Mattermost Server deployed via [`mattermost`](charts/mattermost/) or [`mattermost-operator`](charts/mattermost-operator/). |
| [`mattermost-chaos-engine`](charts/mattermost-chaos-engine/) | Deprecated | Unmaintained internal testing chart; no replacement. |

## Getting Started

[Helm](https://helm.sh) must be installed to use these charts. Refer to the [Helm documentation](https://helm.sh/docs/) to get started.

Add and update the Mattermost Helm repository:

```bash
helm repo add mattermost https://helm.mattermost.com
helm repo update
```

List the available charts:

```bash
helm search repo mattermost
```

See each chart's individual `README.md` for configuration values and installation instructions.

## Local Development

### Requirements

1. Install [GNU Make](https://www.gnu.org/software/make/).
2. Install [Docker](https://docs.docker.com/engine/install/).
3. Install [kind](https://kind.sigs.k8s.io/docs/user/quick-start/).

### Verify Changes

Run chart and script linting locally:

```bash
make lint
```

### Testing

Run end-to-end chart tests against a local `kind` cluster:

```bash
make test
```

## Contributing

We welcome contributions. Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines, and join the [Mattermost Community Server](https://community.mattermost.com) to discuss development and chart maintenance with the team.

## Security Bulletins

If you deploy Mattermost in production, we strongly recommend subscribing to the [Mattermost Security Bulletin](https://mattermost.com/security-updates/#sign-up) to receive notifications of critical security releases.

## License

See the [LICENSE.txt](LICENSE.txt) file for license rights and limitations.
