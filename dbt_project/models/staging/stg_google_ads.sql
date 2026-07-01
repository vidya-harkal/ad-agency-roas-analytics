-- Bronze layer: handles ONLY Google's specific quirks (cost in micros).
-- Output shape matches the other two platform staging models exactly,
-- so they can be unioned cleanly in the Silver layer.

with source as (

    select * from {{ source('raw', 'google_ads_export') }}

),

renamed as (

    select
        day::date                                  as date,
        lower(replace(account_name, ' ', '_'))     as client,
        campaign_id,
        campaign                                    as campaign_name,
        'google'                                    as channel,
        impressions::int                            as impressions,
        clicks::int                                 as clicks,
        round(cost_micros / 1000000.0, 2)           as spend,   -- Google-specific: cost is in micros
        conversions::int                            as conversions,
        conv_value::float                           as revenue

    from source

)

select * from renamed
