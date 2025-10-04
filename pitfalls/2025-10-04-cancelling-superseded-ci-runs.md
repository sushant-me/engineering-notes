1. Grouping on the workflow name alone. Every branch shares one group, so a push to `main` cancels a run started from a feature branch.
   Symptom: cancelled runs whose head commit belongs to a different branch from the one that triggered the cancellation.
2. `cancel-in-progress` on a deploy job. A superseded run is cancelled mid-apply, leaving a partially applied release behind.
   Symptom: a job cancelled at the apply step and an environment that is neither the old nor the new version.
3. Matrix `fail-fast` hiding real signal. It defaults to true and cancels the sibling legs as soon as one fails.
   Symptom: one failure with every other version reported as cancelled, so nothing is learned about them.
4. Cancellation racing the cache save. A cancelled job never reaches the post-step that stores the cache.
   Symptom: "cache not found" on the run after a force-push, with a correspondingly longer install.
5. Cancelling work that already had a side effect. Cancellation stops the logs, not the push, the release or the deployment that already happened.
   Symptom: an image tag or a release in the registry with no successful workflow run behind it.
