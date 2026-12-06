do $$
begin
    drop table if exists olap.fact_sales cascade;
    drop sequence if exists olap.seq_fact_sales;
    create sequence olap.seq_fact_sales as bigint;

    create table olap.fact_sales (
        id bigint primary key default nextval('olap.seq_fact_sales'),
        time_id bigint not null, -- гранула времени 1 месяц
        company_id bigint not null,
        storage_id bigint not null,
        product_id bigint not null,
        range_id bigint not null,
        category_id bigint not null,
        personnel_id bigint not null,
        quantity numeric(18,4),
        amount numeric(18,2),
        date_add timestamp default now()
    );

    alter table olap.fact_sales add constraint fk_fact_sales_time foreign key (time_id) references olap.dim_time (id);

    alter table olap.fact_sales add constraint fk_fact_sales_storage foreign key (storage_id) references olap.dim_storages (external_id);

    alter table olap.fact_sales add constraint fk_fact_sales_product foreign key (product_id) references olap.dim_products (external_id);

    alter table olap.fact_sales add constraint fk_fact_sales_range foreign key (range_id) references olap.dim_ranges (external_id);

    alter table olap.fact_sales add constraint fk_fact_sales_category foreign key (category_id) references olap.dim_categories (external_id);

    alter table olap.fact_sales add constraint fk_fact_sales_personnel foreign key (personnel_id) references olap.dim_personnel (external_id);
end $$;