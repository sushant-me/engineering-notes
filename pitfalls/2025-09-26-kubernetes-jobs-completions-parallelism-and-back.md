1. Confusing `completions` with replicas. `completions` is how many successful pod completions the Job needs and `parallelism` is the concurrent ceiling, so `parallelism: 10, completions: 1` runs ten pods to obtain one success and discards the rest of the work.

2. Treating `backoffLimit` as per pod. Failures increment one Job-level counter, and reaching the limit marks the Job `Failed` even while another pod is still running or still needed; the symptom is `BackoffLimitExceeded` with work outstanding.

3. Setting `restartPolicy: Always`. A Job's pod template accepts only `OnFailure` or `Never`, so `Always` is rejected at admission with a message naming the field.

4. Reading `activeDeadlineSeconds` as a retry budget. It bounds wall-clock time, so when it expires the Job is failed and running pods are terminated mid-flight; the symptom is pods in `Terminated` with `DeadlineExceeded` and no result written.

5. Counting distinct pod names as attempts. With `restartPolicy: OnFailure` a retry restarts the container inside the same pod, so a view that counts pods undercounts attempts; with `Never` each retry is a new pod and the two look completely different.
