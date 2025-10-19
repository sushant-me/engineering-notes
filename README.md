# devlog

Notes on software engineering, security research and the tooling
around them - written up as I work through them. Each entry is a
short, self-contained note, plus the runnable example, the command
that confirms it, and the failure modes worth remembering.

Entries: 108

## Index

- [2025-10-19 - SQLite WAL mode: many readers, one writer](logs/2025-10-19.md)
- [2025-10-18 - ReDoS: catastrophic backtracking in regular expressions](logs/2025-10-18.md)
- [2025-10-17 - Docker multi-stage builds and digest pinning](logs/2025-10-17.md)
- [2025-10-16 - What a TLS client actually verifies in a certificate chain](logs/2025-10-16.md)
- [2025-10-15 - Structured concurrency with asyncio.TaskGroup](logs/2025-10-15.md)
- [2025-10-14 - Linux capabilities as a narrower replacement for setuid-root](logs/2025-10-14.md)
- [2025-10-13 - HTTP request smuggling: the CL.TE and TE.CL desync](logs/2025-10-13.md)
- [2025-10-12 - Git commit dates: author vs committer, and how the contribution graph reads them](logs/2025-10-12.md)
- [2025-10-11 - Backpressure: bounded queues and load shedding](logs/2025-10-11.md)
- [2025-10-10 - Dead letter queues and poison messages](logs/2025-10-10.md)
- [2025-10-09 - At-least-once delivery and idempotent consumers](logs/2025-10-09.md)
- [2025-10-08 - Cache keys, Vary, and serving the wrong variant](logs/2025-10-08.md)
- [2025-10-07 - s-maxage and stale-while-revalidate in Cache-Control](logs/2025-10-07.md)
- [2025-10-06 - Build once, then promote the same artifact](logs/2025-10-06.md)
- [2025-10-05 - Blue/green versus canary releases](logs/2025-10-05.md)
- [2025-10-04 - Cancelling superseded CI runs](logs/2025-10-04.md)
- [2025-10-03 - CI dependency caches keyed on the lockfile hash](logs/2025-10-03.md)
- [2025-10-02 - Lifecycle meta-arguments that change the blast radius](logs/2025-10-02.md)
- [2025-10-01 - Locking provider and module versions](logs/2025-10-01.md)
- [2025-09-30 - count versus for_each in Terraform](logs/2025-09-30.md)
- [2025-09-29 - Detecting infrastructure drift without changing it](logs/2025-09-29.md)
- [2025-09-28 - Rolling updates: maxSurge and maxUnavailable](logs/2025-09-28.md)
- [2025-09-27 - ConfigMap and Secret changes do not restart pods](logs/2025-09-27.md)
- [2025-09-26 - Kubernetes Jobs: completions, parallelism and backoffLimit](logs/2025-09-26.md)
- [2025-09-25 - Autoscaling on queue depth instead of CPU](logs/2025-09-25.md)
- [2025-09-24 - PodDisruptionBudgets and voluntary disruption](logs/2025-09-24.md)
- [2025-09-23 - Liveness, readiness and startup probes do different jobs](logs/2025-09-23.md)
- [2025-09-22 - Kubernetes requests, limits and QoS classes](logs/2025-09-22.md)
- [2025-09-21 - Base images: slim, alpine and the musl trap](logs/2025-09-21.md)
- [2025-09-20 - Build cache mounts for package managers](logs/2025-09-20.md)
- [2025-09-19 - .dockerignore and the cost of the build context](logs/2025-09-19.md)
- [2025-09-18 - Docker layer caching depends on instruction order](logs/2025-09-18.md)
- [2025-09-16 - Dead tuples, autovacuum and table bloat](logs/2025-09-16.md)
- [2025-09-15 - Extended statistics for correlated columns](logs/2025-09-15.md)
- [2025-09-14 - Range partitioning and partition pruning](logs/2025-09-14.md)
- [2025-09-13 - Foreign keys do not index the referencing column](logs/2025-09-13.md)
- [2025-09-12 - UUID versus bigint primary keys and index locality](logs/2025-09-12.md)
- [2025-09-09 - PgBouncer transaction pooling and what it breaks](logs/2025-09-09.md)
- [2025-09-08 - Deadlocks and consistent lock ordering](logs/2025-09-08.md)
- [2025-09-07 - Composite index column order is not arbitrary](logs/2025-09-07.md)
- [2025-09-06 - Finding the expensive queries with pg_stat_statements](logs/2025-09-06.md)
- [2025-09-05 - Normalization, and when to break it deliberately](logs/2025-09-05.md)
- [2025-09-04 - Transaction isolation: read committed versus repeatable read](logs/2025-09-04.md)
- [2025-09-03 - Covering indexes and index-only scans](logs/2025-09-03.md)
- [2025-09-02 - The N+1 query problem and how an ORM hides it](logs/2025-09-02.md)
- [2025-09-01 - Planner statistics: what ANALYZE actually collects](logs/2025-09-01.md)
- [2025-08-31 - Partial indexes for a hot subset](logs/2025-08-31.md)
- [2025-08-30 - Reading EXPLAIN ANALYZE without guessing](logs/2025-08-30.md)
- [2025-08-29 - Hashing evidence at acquisition time](logs/2025-08-29.md)
- [2025-08-28 - Clock skew breaks log correlation](logs/2025-08-28.md)
- [2025-08-27 - Alert suppression needs a state change, not a threshold](logs/2025-08-27.md)
- [2025-08-26 - Defanging indicators before you paste them anywhere](logs/2025-08-26.md)
- [2025-08-25 - Estimating packer use from section entropy](logs/2025-08-25.md)
- [2025-08-24 - Triaging an unknown file: hashes, file type and imports](logs/2025-08-24.md)
- [2025-08-23 - Defender attack surface reduction rules for Office](logs/2025-08-23.md)
- [2025-08-22 - certutil as a download client and how to detect it](logs/2025-08-22.md)
- [2025-08-21 - PowerShell 4104 logging decodes -EncodedCommand](logs/2025-08-21.md)
- [2025-08-20 - WMI event subscriptions: Sysmon Events 19, 20 and 21](logs/2025-08-20.md)
- [2025-08-19 - Scheduled task persistence: Event 4698 and the task XML](logs/2025-08-19.md)
- [2025-08-18 - Golden ticket detection: a TGS without a TGT](logs/2025-08-18.md)
- [2025-08-17 - Kerberoasting: RC4 TGS requests in Event 4769](logs/2025-08-17.md)
- [2025-08-16 - Detecting LSASS access with Sysmon Event ID 10](logs/2025-08-16.md)
- [2025-08-15 - Windows 4688 and Sysmon Event 1: what each records](logs/2025-08-15.md)
- [2025-08-14 - Detecting a container that can see the host PID namespace](logs/2025-08-14.md)
- [2025-08-13 - Auditing Kubernetes permissions with kubectl auth can-i](logs/2025-08-13.md)
- [2025-08-12 - Kubernetes audit logs: what a pod exec looks like](logs/2025-08-12.md)
- [2025-08-11 - Docker runtime flags that narrow the attack surface](logs/2025-08-11.md)
- [2025-08-10 - Falco: detecting an interactive shell in a container](logs/2025-08-10.md)
- [2025-08-09 - AIDE: baselining file integrity on a Linux host](logs/2025-08-09.md)
- [2025-08-08 - Hidden kernel modules: comparing /proc/modules and /sys/module](logs/2025-08-08.md)
- [2025-08-07 - /etc/ld.so.preload and the LD_PRELOAD hook](logs/2025-08-07.md)
- [2025-08-06 - A running process whose binary is deleted](logs/2025-08-06.md)
- [2025-08-05 - systemd drop-in files as a persistence location](logs/2025-08-05.md)
- [2025-08-04 - Spotting AS-REP roasting in a packet capture](logs/2025-08-04.md)
- [2025-08-03 - DNS tunneling: entropy and label length in query logs](logs/2025-08-03.md)
- [2025-08-01 - JA3: fingerprinting a TLS client from its ClientHello](logs/2025-08-01.md)
- [2025-07-31 - Finding port scans by flow failure ratios](logs/2025-07-31.md)
- [2025-07-30 - Suricata EVE JSON: linking alerts to flows](logs/2025-07-30.md)
- [2025-07-29 - tshark: reassembling a single TCP stream](logs/2025-07-29.md)
- [2025-07-28 - Zeek conn.log: one row per connection and the uid](logs/2025-07-28.md)
- [2025-07-27 - Volatility 3 malfind: pages that should not be executable](logs/2025-07-27.md)
- [2025-07-25 - Volatility 3: pslist versus psscan for hidden processes](logs/2025-07-25.md)
- [2025-07-24 - Shimcache versus Amcache: which one shows execution](logs/2025-07-24.md)
- [2025-07-23 - Timestomping: comparing $STANDARD_INFORMATION and $FILE_NAME](logs/2025-07-23.md)
- [2025-07-22 - Prefetch: execution evidence and what it cannot prove](logs/2025-07-22.md)
- [2025-07-21 - Sigma rules and the conversion to a SIEM query](logs/2025-07-21.md)
- [2025-07-20 - Splunk: stats versus tstats on indexed fields](logs/2025-07-20.md)
- [2025-07-19 - journalctl field filters instead of grep](logs/2025-07-19.md)
- [2025-07-18 - wtmp and btmp: login records that survive log rotation](logs/2025-07-18.md)
- [2025-07-17 - auditd file watches: the -w rule and its limits](logs/2025-07-17.md)
- [2025-07-16 - Sysmon Event ID 1: reading a process-creation record](logs/2025-07-16.md)
- [2025-07-15 - Rotating a leaked secret: revoke, replace, then verify](logs/2025-07-15.md)
- [2025-07-14 - Secure code review starts at the authorization checks](logs/2025-07-14.md)
- [2025-07-13 - Why .env files end up inside container images](logs/2025-07-13.md)
- [2025-07-12 - Dynamic database credentials with Vault](logs/2025-07-12.md)
- [2025-07-11 - Minimizing a crashing input with afl-tmin](logs/2025-07-11.md)
- [2025-07-10 - Coverage-guided fuzzing: what the coverage map means](logs/2025-07-10.md)
- [2025-07-09 - SAST and DAST see different bugs](logs/2025-07-09.md)
- [2025-07-08 - Keyless signing with Sigstore cosign](logs/2025-07-08.md)
- [2025-07-07 - SBOM formats: CycloneDX versus SPDX](logs/2025-07-07.md)
- [2025-07-06 - The lockfile is the real dependency set](logs/2025-07-06.md)
- [2025-07-04 - Typosquatting: edit distance as a supply-chain signal](logs/2025-07-04.md)
- [2025-07-03 - Dependency confusion: internal names on public registries](logs/2025-07-03.md)
- [2025-07-02 - Finding secrets in git history](logs/2025-07-02.md)
- [2025-06-29 - Attack trees: decomposing an attacker's goal](logs/2025-06-29.md)
- [2025-06-26 - Subdomain takeover via dangling CNAME records](logs/2025-06-26.md)
- [2025-06-23 - File upload validation: extension, magic bytes and storage path](logs/2025-06-23.md)
- [2025-06-22 - Race conditions on single-use operations](logs/2025-06-22.md)

## Snippets

Runnable extractions of the examples: [snippets/](snippets/).

## Reference

- [checks/](checks/) - how to confirm each note's behaviour yourself
- [cheatsheets/](cheatsheets/) - the invocation, flags and gotchas, on one page
- [pitfalls/](pitfalls/) - the ways each of these bites, and the symptom
- [projects/](projects/) - small tools built out of the same topics

## Tools

- [gh_contrib_audit.py](tools/gh_contrib_audit.py) - list the days a GitHub contribution calendar has no contributions for.
