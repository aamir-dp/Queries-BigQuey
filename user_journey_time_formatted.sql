SELECT
  user_pseudo_id,
  stream_id,
  event_name,
  event_timestamp,
  LAG(event_name) OVER (
    PARTITION BY user_pseudo_id, stream_id
    ORDER BY event_timestamp
  ) AS previous_event_name,
  LEAD(event_name) OVER (
    PARTITION BY user_pseudo_id, stream_id
    ORDER BY event_timestamp
  ) AS next_event_name
FROM
  `just-zoo-420611.analytics_438850906.events_*`
WHERE
  user_pseudo_id = '0b0885f718ece77dd46ab5665c2c4dff'
  AND stream_id = '9830031855'
ORDER BY
  event_timestamp ASC;
