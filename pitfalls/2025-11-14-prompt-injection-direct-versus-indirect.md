1. Filtering only the user prompt. The instruction that matters arrives inside a fetched page, a document or a tool result.
   Symptom: the injection succeeds while the input filter logs nothing unusual.
2. Trusting the model's output at a downstream sink. Text the model produced from untrusted content is treated as trusted.
   Symptom: a page containing markup, a query, or a shell fragment that originated in a document rather than in code.
3. Giving the agent credentials it does not need. Anything the agent can read it can be asked to include in a reply.
   Symptom: secrets appearing in an answer or in a tool-call argument, with no exploitation beyond a crafted document.
4. Allowing side effects without approval. Sending mail, deleting a resource or moving money on the model's judgement makes a text bug irreversible.
   Symptom: a real action taken by a run whose only input was untrusted content.
5. Detecting injection by phrasing. Attackers paraphrase and split payloads, so a keyword rule misses the same attack reworded.
   Symptom: a bypass that shares no wording with the blocked string, and a false sense of coverage.
