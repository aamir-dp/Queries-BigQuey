SELECT
  user_pseudo_id,
  TIMESTAMP_MICROS(event_timestamp) AS event_time_utc,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'message_name') AS message_name,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'message_title') AS message_title,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'message_body') AS message_body,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'campaign') AS campaign,
  event_name
FROM
  `just-zoo-420611.analytics_438850906.events_*`
WHERE
  event_name IN ('notification_receive', 'notification_open')
ORDER BY
  event_timestamp DESC;
