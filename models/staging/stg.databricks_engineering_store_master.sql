with source as (
    select * from {{source ('databricks_data_engineering', 'store_master')}}
),

renamed as (
    select
        format,
        region,
        store_id,
        opening_date,
        store_name
    from source
)

select * from renamed