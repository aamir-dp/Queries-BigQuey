SELECT
  user_pseudo_id,
  stream_id,
  event_name,
  event_timestamp,
  TIMESTAMP_MICROS(event_timestamp) AS event_time_utc,
  LAG(event_name) OVER (
    PARTITION BY user_pseudo_id, stream_id
    ORDER BY event_timestamp
  ) AS previous_event_name,
  LEAD(event_name) OVER (
    PARTITION BY user_pseudo_id, stream_id
    ORDER BY event_timestamp
  ) AS next_event_name
FROM
  `just-zoo-420611.analytics_438850906.events_20251023`
WHERE
  user_pseudo_id = 'a8ddc0617c203f3da70c46b136c3e749'
  AND stream_id = '9830031855'
ORDER BY
  event_timestamp ASC;
