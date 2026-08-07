select
    promotion_id,
    discount
from {{ ref('stg_promotions') }}