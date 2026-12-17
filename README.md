# Mattermost Helm Charts [![Release](https://github.com/mattermost/mattermost-helm/actions/workflows/release.yml/badge.svg)](https://github.com/mattermost/mattermost-helm/actions/workflows/release.yml)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/mattermost)](https://artifacthub.io/packages/search?repo=mattermost)

This repository collects a set of [Helm](https://helm.sh) charts curated by [Mattermost](https://www.mattermost.com).

## Charts

### Official Mattermost Server Charts

If you are looking to deploy Mattermost Server, choose one of the two official charts:

| Chart | Scope | When to use |
|---|---|---|
| [mattermost-operator](charts/mattermost-operator/) | Cluster-scoped (`ClusterRole`, CRDs) | Full lifecycle automation via the Mattermost Operator and `Mattermost` custom resources. |
| [mattermost](charts/mattermost/) | Namespace-scoped (no `ClusterRole`, no CRDs) | Direct Helm deployment for environments with restricted RBAC or without an operator. |

### Companion Charts

Other charts are provided which support or extend existing deployments:

- [mattermost-rtcd](charts/mattermost-rtcd/)
- [mattermost-calls-offloader](charts/mattermost-calls-offloader/)
- [mattermost-push-proxy](charts/mattermost-push-proxy/)

### Deprecated Charts

The following legacy charts are deprecated and will be removed in a future release:

- [mattermost-enterprise-edition](charts/mattermost-enterprise-edition/) — Migrate to [mattermost](charts/mattermost/) or [mattermost-operator](charts/mattermost-operator/).
- [mattermost-team-edition](charts/mattermost-team-edition/) — Migrate to [mattermost](charts/mattermost/) or [mattermost-operator](charts/mattermost-operator/).
- [focalboard](charts/focalboard/) — Use the Mattermost Boards plugin on Mattermost Server ([mattermost](charts/mattermost/) or [mattermost-operator](charts/mattermost-operator/)).
- [mattermost-chaos-engine](charts/mattermost-chaos-engine/) — Unmaintained internal testing chart; no replacement.

## Usage

[Helm](https://helm.sh) must be installed and initialized to use the charts.
Please refer to Helm's [documentation](https://helm.sh/docs/) to get started.

Once Helm is set up properly, add the repo as follows:

```bash
$ helm repo add mattermost https://helm.mattermost.com
```

## Contributing

We welcome contributions.
Please refer to our [contribution guidelines](CONTRIBUTING.md) for details.

## Local Development

### Requirements

1. Install [GNU make](https://www.gnu.org/software/make/).
2. Install [Docker](https://docs.docker.com/engine/install/).
3. Install [Kind](https://kind.sigs.k8s.io/docs/user/quick-start/).

### Verify Changes

To verify changes and execute lint, please execute below command:

```
make lint
```

### Testing

To execute chart tests locally, please execute below command:

```
make test
```
