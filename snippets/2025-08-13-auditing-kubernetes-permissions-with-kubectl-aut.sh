# Auditing Kubernetes permissions with kubectl auth can-i (2025-08-13)

kubectl auth can-i --list
kubectl auth can-i create pods/exec \
  --as=system:serviceaccount:prod:builder -n prod
