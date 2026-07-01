with staged as (

    select * from {{ ref('int_ad_campaigns_unified') }}

),

-- Core metrics (raw facts catalog)
metrics as (

    select
        *,
        case when impressions > 0 then round(100.0 * clicks / impressions, 3) else 0 end        as ctr_pct,
        case when clicks > 0 then round(spend / clicks, 2) else null end                          as cpc,
        case when conversions > 0 then round(spend / conversions, 2) else null end                as cpa,
        case when clicks > 0 then round(100.0 * conversions / clicks, 3) else 0 end                as conversion_rate_pct,
        case when spend > 0 then round(revenue / spend, 3) else 0 end                              as roas

    from staged

),

-- Business metrics: trend (strategic + tactical level)
with_trend as (

    select
        *,
        avg(roas) over (
            partition by client, channel
            order by date
            rows between 6 preceding and current row
        ) as channel_roas_7d_trailing_avg,

        avg(roas) over (
            partition by client
            order by date
            rows between 6 preceding and current row
        ) as blended_roas_7d_trailing_avg

    from metrics

),

-- Business metrics: anomaly flag (operational level)
flagged as (

    select
        *,
        case when conversions = 0 and clicks > 50 then true else false end as anomaly_zero_conversions

    from with_trend

)

select * from flagged
