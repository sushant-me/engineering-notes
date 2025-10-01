1. Not committing `.terraform.lock.hcl`. Every machine re-resolves the version constraint, so CI and a workstation can select different provider builds for the same configuration. Symptom: a plan that reports a provider version change with no code change.

2. Using a branch or moving tag as a module source. `?ref=main` is resolved at init time, so the module can change underneath a configuration that was not edited. Symptom: the same commit planning differently a week later.

3. Running `terraform init -upgrade` casually. It re-selects the newest version the constraint allows and rewrites the recorded hashes. Symptom: a large provider upgrade buried inside an unrelated pull request.

4. Recording hashes for only one platform. The lock file lists hashes per platform, so one generated on macOS fails on a Linux runner with a message that the package does not match any of the checksums in the dependency lock file. Symptom: CI cannot init while the local machine can.

5. Treating `>=` as a pin. A lower bound still lets `init -upgrade` jump to any later release, including a major version with a changed schema. Symptom: a plan proposing to recreate resources after a routine init.
