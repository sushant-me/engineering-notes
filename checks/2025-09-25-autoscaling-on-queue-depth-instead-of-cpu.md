**An autoscaler driven by queue depth reads its target from the external metrics API, so the observed value tracks the backlog instead of CPU utilisation.**

```bash
kubectl get hpa -A -o custom-columns='NS:.metadata.namespace,NAME:.metadata.name,TARGET:.status.currentMetrics[*].external.metric.name,CUR:.status.currentReplicas,WANT:.status.desiredReplicas'
kubectl get --raw /apis/external.metrics.k8s.io/v1beta1 | head -c 200
```

The output that confirms it: the TARGET column names a backlog metric such as `rabbitmq_queue_messages_ready`, and the raw API request lists that metric in its `resources` array.

What failure looks like: TARGETS reading `<unknown>` because the adapter or the external metrics API is not registered, or WANT stuck equal to CUR while the queue grows, which means the metric is never being scraped.
