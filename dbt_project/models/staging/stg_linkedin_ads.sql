-- Bronze layer: handles ONLY LinkedIn's specific quirk — text date in
-- DD-MM-YYYY format, different from both Google (ISO) and Meta (MM/DD/YYYY).

with source as (

    select * from {{ source('raw', 'linkedin_ads_export') }}

),

renamed as (

    select
        to_date(date_str, 'DD-MM-YYYY')                                as date,
        lower(replace(account_name, ' ', '_'))                        as client,
        lower(replace(account_name, ' ', '_')) || '_linkedin_01'      as campaign_id,
        campaign_name,
        'linkedin'                                                     as channel,
        impressions::int                                               as impressions,
        clicks::int                                                    as clicks,
        total_spent_inr::float                                         as spend,
        conversions::int                                               as conversions,
        conversion_value::float                                        as revenue

    from source

)

select * from renamed
