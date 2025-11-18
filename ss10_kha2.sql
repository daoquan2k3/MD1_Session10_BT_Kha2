create table ss10_kha2.customers (
    id serial primary key ,
    name varchar(100),
    credit_limit int
);

create table ss10_kha2.orders (
    id serial primary key ,
    customer_id int references ss10_kha2.customers(id),
    order_amount int
);

INSERT INTO ss10_kha2.customers (name, credit_limit) VALUES
    ('Nguyễn Văn An', 50000000),
    ('Trần Thị Bình', 80000000),
    ('Lê Minh Châu', 30000000),
    ('Mai Anh Tuấn', 35000000),
    ('Đinh Thị Thu Trang', 70000000);

INSERT INTO ss10_kha2.orders (customer_id, order_amount) VALUES
    (1, 12000000), (1, 8500000),  (1, 21000000),
    (2, 35000000), (2, 18000000),
    (3, 15000000),
    (4, 48000000), (4, 32000000), (4, 29000000),
    (5, 22000000), (5, 9800000);

create or replace function check_credit_limit()
    returns trigger
as
$$
declare
    p_credit_limit int;
begin
    select credit_limit into p_credit_limit from ss10_kha2.customers where id = new.customer_id;
    if new.order_amount > p_credit_limit then
        raise exception 'Không đủ tiền';
    else
        return new;
    end if;
end;
$$ language plpgsql;

create or replace trigger trg_check_credit before insert on ss10_kha2.orders
    for each row
    execute function check_credit_limit();

insert into ss10_kha2.orders (customer_id, order_amount)
VALUES (2, 800000000);