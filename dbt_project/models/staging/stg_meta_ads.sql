-- Bronze layer: handles ONLY Meta's specific quirks — text date in MM/DD/YYYY
-- format, and no clean numeric campaign ID column (Meta's export gives an
-- Ad Set Name instead, so we derive an ID matching Google's naming convention).

with source as (

    select * from {{ source('raw', 'meta_ads_export') }}

),

renamed as (

    select
        to_date(reporting_starts, 'MM/DD/YYYY')                             as date,
        lower(replace(ad_account_name, ' ', '_'))                          as client,
        lower(replace(ad_account_name, ' ', '_')) || '_meta_01'            as campaign_id,
        campaign_name,
        'meta'                                                              as channel,
        impressions::int                                                    as impressions,
        link_clicks::int                                                    as clicks,
        amount_spent_inr::float                                             as spend,
        purchases::int                                                      as conversions,
        purchase_conversion_value::float                                    as revenue

    from source

)

select * from renamed
