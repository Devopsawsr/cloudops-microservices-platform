#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
: "${IMAGE_TAG:?Set IMAGE_TAG to the published angular image tag}"
[[ "$IMAGE_TAG" == angular-* ]] || exit 1
REGISTRY=981625497990.dkr.ecr.us-east-1.amazonaws.com
test "$(aws sts get-caller-identity --query Account --output text)" = 981625497990
test "$(kubectl config current-context)" = "arn:aws:eks:us-east-1:981625497990:cluster/reddy-ebooks"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
kubectl kustomize infra/k8s/overlays/angular-dev > "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-gateway --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/gateway:0.1|image: $REGISTRY/reddy/buddu-ebooks-gateway:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-web --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/web:0.1|image: $REGISTRY/reddy/buddu-ebooks-web:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-auth --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/auth:0.1|image: $REGISTRY/reddy/buddu-ebooks-auth:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-catalog --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/catalog:0.1|image: $REGISTRY/reddy/buddu-ebooks-catalog:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-cart --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/cart:0.1|image: $REGISTRY/reddy/buddu-ebooks-cart:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-orders --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/orders:0.1|image: $REGISTRY/reddy/buddu-ebooks-orders:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-learning --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/learning:0.1|image: $REGISTRY/reddy/buddu-ebooks-learning:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-labs --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/labs:0.1|image: $REGISTRY/reddy/buddu-ebooks-labs:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-community --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/community:0.1|image: $REGISTRY/reddy/buddu-ebooks-community:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-certificates --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/certificates:0.1|image: $REGISTRY/reddy/buddu-ebooks-certificates:$IMAGE_TAG|g" "$tmp"
aws ecr describe-images --region us-east-1 --repository-name reddy/buddu-ebooks-leaderboard --image-ids imageTag="$IMAGE_TAG" >/dev/null
sed -i "s|image: cloudops/leaderboard:0.1|image: $REGISTRY/reddy/buddu-ebooks-leaderboard:$IMAGE_TAG|g" "$tmp"
if grep -q 'image: cloudops/' "$tmp"; then echo "Unresolved images"; exit 1; fi
kubectl apply -f infra/k8s/overlays/angular-dev/namespace.yaml
kubectl apply --dry-run=server -f "$tmp"
kubectl apply -f "$tmp"
kubectl -n cloudops-angular-dev get pods
