**The three probes have separate endpoints and separate consequences: readiness only removes the pod from the Service, liveness restarts the container, and a startup probe suspends both until it passes once.**

```bash
kubectl get pod web-0 -o jsonpath='{.spec.containers[0].readinessProbe.httpGet.path} {.spec.containers[0].livenessProbe.httpGet.path}{"\n"}'
kubectl get pod web-0 -o jsonpath='{.status.containerStatuses[0].restartCount}{"\n"}'
kubectl get endpointslice -l kubernetes.io/service-name=web \
  -o jsonpath='{range .items[*].endpoints[*]}{.addresses[0]} ready={.conditions.ready}{"\n"}{end}'
```

Confirmation: the two probe paths differ (for example `/ready` and `/livez`, or `/healthz` and a deeper dependency check), the restart count stays at 0 while traffic is served, and the endpoint slice lists the pod address with `ready=true`.

Failure looks like both probes pointing at one `/healthz` that queries the database: a brief dependency blip then fails liveness and every replica restarts together, which shows up as a rising `restartCount` across pods while the endpoints list empties. The mirror image is a restart count climbing on pods that readiness had already taken out of rotation, which means a healthy container was killed.
