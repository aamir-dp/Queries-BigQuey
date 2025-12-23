SELECT
  user_pseudo_id,
  TIMESTAMP_MICROS(event_timestamp) AS event_time_utc,
  event_name,
  geo.country AS country
FROM
  `just-zoo-420611.analytics_438850906.events_*`
WHERE
  event_name = 'in_app_purchase'
  AND stream_id = '9830031855'
ORDER BY
  event_timestamp ASC;
