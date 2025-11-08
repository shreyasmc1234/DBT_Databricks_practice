--select * from dbt_tutor_dev.source.fact_sales

{{
  config(
    materialized = 'view',
    )
}}

select * from {{source ('source','fact_sales')}}