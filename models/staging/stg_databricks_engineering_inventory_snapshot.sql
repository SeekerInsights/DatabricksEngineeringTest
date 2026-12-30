with source as (
    select * from {{source ('databricks_data_engineering', 'inventory_snapshot')}}
),

renamed as (
    select
        try_cast(date as date) as inventory_date,
        store_id,
        product_id,
        try_cast(on_hand_qty as int) as on_hand_quantity,
        try_cast(reorder_level as int),
        try_cast(qty_expiring_next_3_days as int) as expiring_quantity_3_days,
        try_cast(earliest_expiry_date as date)
    from source
)

select * from renamed