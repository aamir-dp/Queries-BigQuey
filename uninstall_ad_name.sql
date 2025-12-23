WITH ordered_events AS (
  SELECT
    user_pseudo_id,
    stream_id,
    event_name,
    event_timestamp,
    geo.country AS country,

    -- Extract ad unit id (if available)
    (SELECT value.string_value 
       FROM UNNEST(event_params) 
       WHERE key = 'ad_unit_id') AS ad_unit,

    LEAD(event_name) OVER (
      PARTITION BY user_pseudo_id, stream_id
      ORDER BY event_timestamp
    ) AS next_event_name
  FROM
    `just-zoo-420611.analytics_438850906.events_*`
),

filtered_events AS (
  SELECT
    *
  FROM
    ordered_events
  WHERE
    event_name NOT IN (
      'user_engagement',
      'session_start',
      'screen_view',
      'first_open',
      'app_remove'
    )
)

SELECT
  user_pseudo_id,
  stream_id,
  country,
  event_name AS last_custom_event_before_app_remove,
  ad_unit,
  event_timestamp AS last_event_timestamp,
  TIMESTAMP_MICROS(event_timestamp) AS last_event_time_utc
FROM
  filtered_events
WHERE
  next_event_name = 'app_remove'
ORDER BY
  event_timestamp DESC;
