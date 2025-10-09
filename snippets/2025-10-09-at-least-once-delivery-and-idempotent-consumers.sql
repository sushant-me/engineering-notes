# At-least-once delivery and idempotent consumers (2025-10-09)

INSERT INTO ledger (message_id, account_id, amount)
VALUES ($1, $2, $3)
ON CONFLICT (message_id) DO NOTHING;
