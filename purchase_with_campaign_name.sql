SELECT
  user_pseudo_id,
  event_name,
  geo.country AS country,
  session_traffic_source_last_click.google_ads_campaign.campaign_name AS Campaign,
  session_traffic_source_last_click.google_ads_campaign.ad_group_name AS Adgroup,
  TIMESTAMP_MICROS(event_timestamp) AS event_time_utc,
  CASE
    WHEN geo.country = 'Germany' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "Europe/Berlin")
    WHEN geo.country = 'Türkiye' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "Europe/Istanbul")
    WHEN geo.country = 'United States' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "America/New_York")
    WHEN geo.country = 'Brazil' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "America/Sao_Paulo")
    WHEN geo.country = 'Indonesia' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "Asia/Jakarta")
    WHEN geo.country = 'Mexico' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "America/Mexico_City")
    WHEN geo.country = 'India' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "Asia/Kolkata")
    WHEN geo.country = 'South Korea' THEN
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "Asia/Seoul")
    ELSE
      DATETIME(TIMESTAMP_MICROS(event_timestamp), "UTC")
  END AS event_time_local
FROM
  `just-zoo-420611.analytics_438850906.events_*`
WHERE
  event_name = 'in_app_purchase'
  AND stream_id = '9830031855'
ORDER BY
  event_timestamp ASC;
