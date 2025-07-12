Vault's database secrets engine creates a database user on demand and revokes it when the lease ends, so the credential never exists in configuration or in a repository.

| step | invocation |
|---|---|
| enable the engine | `vault secrets enable database` |
| register the connection | `vault write database/config/pg plugin_name=postgresql-database-plugin allowed_roles=readonly connection_url="postgresql://{{username}}:{{password}}@db:5432/app" username=vault_admin password=...` |
| define the role | `vault write database/roles/readonly db_name=pg default_ttl=1h max_ttl=24h creation_statements="CREATE ROLE \"{{name}}\" LOGIN PASSWORD '{{password}}' VALID UNTIL '{{expiration}}'; GRANT SELECT ON ALL TABLES IN SCHEMA public TO \"{{name}}\";"` |
| issue a credential | `vault read database/creds/readonly` |
| renew | `vault lease renew database/creds/readonly/<lease_id>` |
| revoke | `vault lease revoke -prefix database/creds/readonly` |
| application auth | a Kubernetes service account, AppRole or cloud IAM role - never a static Vault token baked into the image |
| rotate the root credential | `vault write -f database/rotate-root/pg` |

Gotchas: `default_ttl` is capped by `max_ttl`, so a process that outlives the maximum must read a fresh credential rather than renew - and reading one per request exhausts database connections. Revoking by hand with `DROP ROLE` leaves the lease in Vault's table, so the next renew or revoke reports a role that no longer exists.
