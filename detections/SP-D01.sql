-- Context instruction signal
SELECT event_id, timestamp_utc, trace_id, asset, identity, reason
FROM telemetry
WHERE source = 'model_gateway'
  AND event_type = 'classification'
  AND outcome = 'flagged'
  AND policy_state = 'untrusted_context'
ORDER BY timestamp_utc, event_id;
