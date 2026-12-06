select
    'insert into olap.fact_vendor_relation'
    + '(time_id, vendor_id, company_id, storage_id, product_id, range_id, quantity, amount) values ('
    + '(select dt.id from olap.dim_time dt where '''
    + convert(varchar(10), min(d.period), 23)
    + '''::date between dt.month_start and dt.month_end), '
    + cast(o.vendorid as varchar(20)) + ', '
    + cast(d.companyid as varchar(20)) + ', '
    + cast(o.storageid as varchar(20)) + ', '
    + cast(o.productid as varchar(20)) + ', '
    + cast(p.sizeid as varchar(20)) + ', '
    + cast(cast(sum(o.[count]) as decimal(18,4)) as varchar(40)) + ', '
    + cast(cast(sum(o.amount) as decimal(18,2)) as varchar(40)) + ');'
from [dbo].[bm_storageoperations] as o
join [dbo].[bm_journalbarnetdocs] as d on d.id = o.documentid
join [dbo].[product] as p on p.id = o.productid
where o.operationid = 1
  and d.documenttypeid = 4
  and d.isuse = 1
  and d.period between '2000-01-01' and '2029-01-01'
group by
    datefromparts(year(d.period), month(d.period), 1),
    o.vendorid,
    d.companyid,
    o.storageid,
    o.productid,
    p.sizeid;
