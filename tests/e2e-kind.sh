#!/bin/bash

set -o errexit
set -o nounset
set -o pipefail

changed=$( docker run --rm -u "$(id -u):$(id -g)" \
        --entrypoint '/bin/sh' \
        -v "$(pwd):/src" \
        -w /src \
        "${DOCKER_IMAGE_CT}" \
        -c \
        "ls > /dev/null && ct list-changed --config ${CT_CONFIG}")
    
		
if [[ -z "$changed" ]]; then
    echo 'No chart changes detected.'
    exit 0
fi

echo "Chart changes detected.Changed Charts:"
echo "${changed}"

cluster_name=$(kind get clusters | grep "${CLUSTER_NAME:-N/A}" || echo "N/A")

if [[ "$cluster_name" != "${CLUSTER_NAME}" ]]; then
    kind create cluster --name "$CLUSTER_NAME" --config "${KIND_CONFIG}" --wait 120s
fi

docker run --rm -u "$(id -u):$(id -g)" --interactive --network host \
    --entrypoint '/bin/sh' \
    -v "$HOME/.kube/config:/src/.kube/config" \
    -v "$(pwd):/src" \
    -w /src \
    -e KUBECONFIG='/src/.kube/config' \
    "${DOCKER_IMAGE_CT}" \
    -c \
    "kubectl apply -f - && kubectl rollout status deployment/postgres -n default --timeout=120s" <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: postgres
  namespace: default
spec:
  replicas: 1
  selector:
    matchLabels:
      app: postgres
  template:
    metadata:
      labels:
        app: postgres
    spec:
      containers:
        - name: postgres
          image: postgres:16-alpine
          ports:
            - containerPort: 5432
          env:
            - name: POSTGRES_USER
              value: mmuser
            - name: POSTGRES_PASSWORD
              value: mmuser-password
            - name: POSTGRES_DB
              value: mattermost
---
apiVersion: v1
kind: Service
metadata:
  name: postgres
  namespace: default
spec:
  selector:
    app: postgres
  ports:
    - port: 5432
      targetPort: 5432
EOF

docker run --rm -u "$(id -u):$(id -g)" --interactive --network host \
    --entrypoint '/bin/sh' \
    -v "$HOME/.kube/config:/src/.kube/config" \
    -v "$(pwd):/src" \
    -w /src \
    -e KUBECONFIG='/src/.kube/config' \
    "${DOCKER_IMAGE_CT}" \
    -c \
    "ls > /dev/null && ct install --config ${CT_CONFIG}"
