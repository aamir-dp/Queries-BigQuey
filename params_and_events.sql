SELECT DISTINCT
  param.key AS param_name
FROM
  `just-zoo-420611.analytics_438850906.events_*`, UNNEST(event_params) AS param
WHERE
  event_name = 'max_ad_impression'  -- Replace with the specific event name
ORDER BY
  param_name
