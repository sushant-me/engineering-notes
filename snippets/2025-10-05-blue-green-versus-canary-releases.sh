# Blue/green versus canary releases (2025-10-05)

kubectl set image deploy/api api=registry/api:1.4.2
kubectl rollout status deploy/api --timeout=120s

# rollback re-points the Deployment at the previous ReplicaSet
kubectl rollout undo deploy/api
