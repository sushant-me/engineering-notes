1. Treating a file capability as a sandbox. `cap_dac_read_search` on one binary still reads every file the process can reach, and a helper that execs a child without `PR_SET_NO_NEW_PRIVS` can hand the privilege on; the symptom is an unexpected `CapEff` in an unrelated process.

2. Losing the capability on copy. It is stored in the `security.capability` extended attribute, so `cp`, archive extraction and many build steps drop it with no error; the symptom is an empty `getcap` after deploy followed by `EPERM` from a binary that worked in the lab.

3. Reading the bounding set as the granted set. `CapBnd` is the ceiling rather than the grant, so a process can show a full bounding set with an empty effective set and be able to raise nothing.

4. Granting the capability and keeping the rest. Replacing a setuid-root helper with a capability-carrying one that still calls `setuid(0)` or reads a root-only configuration file leaves a wider hole than the original.

5. Expecting the effective set to survive `execve`. For an unprivileged exec the effective set is cleared unless the file grants the effective bit or the capability is ambient, so a capability visible in the parent can be absent in the child.
