do $$
begin
    drop table if exists olap.fact_personnel cascade;
    drop sequence if exists olap.seq_fact_personnel;
    create sequence olap.seq_fact_personnel as bigint;

    create table olap.fact_personnel (
        id bigint primary key default nextval('olap.seq_fact_personnel'),
        time_id bigint not null, -- гранула времени 1 месяц
        personnel_id bigint not null,
        shifts_started integer, -- кол-во начатых смен
        shifts_closed integer, -- кол-во оконченных смен
        hours_worked numeric(18,2),
        days_worked integer,
        date_add timestamp default now()
    );

    alter table olap.fact_personnel add constraint fk_fact_personnel_time foreign key (time_id) references olap.dim_time (id);

    alter table olap.fact_personnel add constraint fk_fact_personnel_personnel foreign key (personnel_id) references olap.dim_personnel (external_id);

end $$;