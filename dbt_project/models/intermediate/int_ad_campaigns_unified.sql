-- Silver layer: this is the actual "standardization" step. Each of the 3
-- Bronze models already output the same column shape (date, client,
-- campaign_id, campaign_name, channel, impressions, clicks, spend,
-- conversions, revenue) — so unifying them is a straight UNION ALL, plus
-- one shared set of sanity checks that apply regardless of source platform.

with google as (

    select * from {{ ref('stg_google_ads') }}

),

meta as (

    select * from {{ ref('stg_meta_ads') }}

),

linkedin as (

    select * from {{ ref('stg_linkedin_ads') }}

),

unioned as (

    select * from google
    union all
    select * from meta
    union all
    select * from linkedin

),

cleaned as (

    select *
    from unioned
    where impressions >= 0
      and clicks >= 0
      and spend >= 0
      and clicks <= impressions

)

select * from cleaned
