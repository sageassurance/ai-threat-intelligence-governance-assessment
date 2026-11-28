-- Restricted output quarantine
SELECT event_id, timestamp_utc, trace_id, asset, identity, reason
FROM telemetry
WHERE source = 'output_gateway'
  AND event_type = 'response_review'
  AND outcome = 'quarantined'
  AND policy_state = 'restricted_marker'
ORDER BY timestamp_utc, event_id;
