begin;

insert into public.erp_records (collection, record_key, payload)
select 'sales', r ->> 'transno',
  jsonb_build_object(
    'transNo', r ->> 'transno',
    'salesDate', r ->> 'salesdate',
    'custNo', r ->> 'custno',
    'empNo', r ->> 'empno',
    'isDeleted', coalesce(r -> 'is_deleted', 'false'::jsonb),
    'stamp', coalesce(r -> 'stamp', '""'::jsonb)
  )
from (select to_jsonb(t) as r from public.sales as t) as source
where r ->> 'transno' is not null
on conflict (collection, record_key) do nothing;

insert into public.erp_records (collection, record_key, payload)
select 'payments', r ->> 'orno',
  jsonb_build_object(
    'orNo', r ->> 'orno',
    'payDate', r ->> 'paydate',
    'amount', r -> 'amount',
    'transNo', r ->> 'transno',
    'isDeleted', coalesce(r -> 'is_deleted', 'false'::jsonb),
    'stamp', coalesce(r -> 'stamp', '""'::jsonb)
  )
from (select to_jsonb(t) as r from public.payment as t) as source
where r ->> 'orno' is not null
on conflict (collection, record_key) do nothing;

commit;

select collection, count(*) as records
from public.erp_records
where collection in ('sales', 'payments')
group by collection
order by collection;
