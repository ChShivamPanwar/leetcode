with first_order as (
    select customer_id,
    min(order_date) as od,
    min(customer_pref_delivery_date) as cpd
    from delivery
    group by customer_id
)
select round(avg(
    case when f.od=f.cpd then 1
    else 0
    end
    )*100,2) as immediate_percentage
    from first_order f;