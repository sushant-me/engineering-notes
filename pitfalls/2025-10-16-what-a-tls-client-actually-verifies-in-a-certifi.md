1. Reading only `Verify return code: 0`. `openssl s_client` prints it and completes the handshake even when the name check fails.
   Symptom: a "TLS is fine" conclusion followed by a `hostname mismatch` error from the application.
2. Expecting a CN to be enough. Current stacks require a `subjectAltName` entry, and a legacy client that falls back hides the gap.
   Symptom: the same URL works from an old tool and fails from curl, Go or Java.
3. Ignoring the EKU. A certificate issued for `serverAuth` must not be accepted for client authentication.
   Symptom: mTLS fails at the handshake with `unsupported certificate purpose` and no useful detail on the client side.
4. Forgetting the intermediate. Verifying locally against a full-chain file does not prove the server sends that chain.
   Symptom: `openssl verify -CAfile fullchain.pem leaf.pem` succeeds while curl reports `unable to get local issuer certificate`.
5. Assuming one trust store. Browsers, Java, Go and Python each use their own, and a private CA added to one is invisible to the rest.
   Symptom: the URL succeeds in a browser and fails in a script on the same machine.
