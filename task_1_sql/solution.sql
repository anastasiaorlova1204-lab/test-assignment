-- history table  

create table if not exists orders_history (
	order_id int,
	status varchar(50),
	valid_from timestamp,
	valid_to timestamp,
	is_current boolean
);

-- sample orders data

insert into stg_orders values
(1001, 'new',        '2026-06-01 09:00:00'),
(1002, 'processing', '2026-06-01 10:00:00'),
(1003, 'shipped',    '2026-06-01 11:00:00'),
(1004, 'delivered',  '2026-06-01 12:00:00'),
(1005, 'cancelled',  '2026-06-01 13:00:00');

-- first load into history table

insert into orders_history (
	order_id,
	status,
	valid_from,
	valid_to,
	is_current
)
select
	order_id,
	status,
	updated_at,
	null,
	true
from stg_orders;

-- next day

truncate table stg_orders;


insert into stg_orders values
(1001, 'processing', '2026-06-02 09:00:00'),
(1002, 'shipped',    '2026-06-02 10:00:00'),
(1003, 'delivered',  '2026-06-02 11:00:00'),
(1004, 'delivered',  '2026-06-02 12:00:00'),
(1005, 'cancelled',  '2026-06-02 13:00:00');

-- Close old versions where status changed

update orders_history h
set
	valid_to = s.updated_at,
	is_current = false
from stg_orders s
where h.order_id = s.order_id
	and h.is_current = true
	and h.status <> s.status;

-- add new versions for updated orders

insert into orders_history (
	order_id,
	status,
	valid_from,
	valid_to,
	is_current
)
select
	s.order_id,
	s.status,
	s.updated_at,
	null,
	true
from stg_orders s
join orders_history h
on s.order_id = h.order_id
where h.valid_to = s.updated_at
	and h.status <> s.status;

-- check the result

select *
from orders_history
order by order_id, valid_from;
