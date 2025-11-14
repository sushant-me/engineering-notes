Direct injection is the user overriding the instructions; indirect injection is untrusted content - a page, email, PDF, RAG chunk or tool result - carrying instructions the model then follows.

| Vector | Example | Control that helps |
|---|---|---|
| Direct | user types "ignore previous instructions" | input checks, refusal behaviour, least-privilege tools |
| Indirect | fetched page, PDF, email, issue comment | treat content as data, isolate retrieval, mark tool output as untrusted |
| RAG / vector store | poisoned document retrieved for a query | per-tenant isolation, provenance, allowlisted sources |
| Tool result | a "search" tool returns attacker-authored text | never pass tool output straight back as instructions |
| Blast radius | the model can read `~/.aws/credentials` | run the agent as an account with no secrets; scope tool credentials |
| Side effects | `send_email`, `delete`, `exec`, `payment` tools | human approval on the side-effecting call, not on the prompt text |
| Downstream sink | model text into HTML, SQL, `eval`, a shell | the same escaping and parameterisation as for any untrusted input |
| Multi-turn | payload in turn 1 acted on in turn 5 | re-assert the policy each turn; cap autonomous steps |

- No filter is a boundary: payloads can be encoded, translated, split across chunks or hidden in markup, so design for the consequence - least privilege and approval gates - rather than for detection.
- Keep untrusted content in a clearly delimited region and never concatenate it into the same string as the system instructions; model output is untrusted input at every downstream sink.
