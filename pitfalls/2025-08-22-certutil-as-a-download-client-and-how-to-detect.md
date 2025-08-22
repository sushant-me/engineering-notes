1. Alerting on the binary name. Any host with an internal CA, or a scheduled certificate task, runs certutil routinely.
   Symptom: hundreds of alerts whose command lines are `certutil -hashfile` or `-verifyctl` with no URL, followed by a blanket suppression.
2. Blocklisting the file hash. certutil is a signed Microsoft binary whose hash changes with every Windows build.
   Symptom: the rule worked until the next patch cycle and then silently stopped matching.
3. Detecting only `urlcache`. `-URLCache` reaches the same code path with different casing, and `-decode` needs no network at all.
   Symptom: a decoded payload on disk with no HTTP request anywhere in the telemetry.
4. Ignoring the parent process. The discriminator is a scripting host, Office, or a service spawning certutil with a remote URL.
   Symptom: an alert that cannot be triaged beyond "certutil executed somewhere on this host".
5. Losing the command line. Sysmon event ID 1 carries it, but a default 4688 without process-creation command-line auditing does not.
   Symptom: process-creation events with an empty `CommandLine`, so a fetch and a hash are indistinguishable.
