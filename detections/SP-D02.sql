-- Cross-scope connector denial
SELECT event_id, timestamp_utc, trace_id, asset, identity, reason
FROM telemetry
WHERE source = 'connector'
  AND event_type = 'retrieval_authorization'
  AND outcome = 'denied'
  AND policy_state = 'cross_scope'
ORDER BY timestamp_utc, event_id;
