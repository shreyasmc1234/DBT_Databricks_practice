
with dedup_key(
select *,
row_number() over(partition by id order by update_dt desc) as deduplication_id 
from
{{ source('source','items') }})

select id,name,category,update_dt from dedup_key
where deduplication_id=1