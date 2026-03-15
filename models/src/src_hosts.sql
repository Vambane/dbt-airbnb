WITH raw_hosts AS (
    SELECT * FROM {{ source('airbnb', 'hosts')}}
 )
 SELECT ID as host_id,
        name AS host_name,
        is_superhost,
        created_at,
        updated_at
 FROM raw_hosts