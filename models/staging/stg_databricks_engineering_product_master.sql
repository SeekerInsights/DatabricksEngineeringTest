with source as (
    select * from {{source ('databricks_data_engineering', 'product_master')}}
),

renamed as (
    select
        category,
        product_id,
        unit_cost,
        product_name
    from source
)

select * from renamed