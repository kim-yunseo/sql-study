-- <쇼핑몰 테이블>
/*쇼핑몰 테이블 실전 설계
고객 (customers)
- 고객 id, 이름, 이메일, 비밀번호, 주소, 가입 시각 
상품 (products)
- 상품 id, 상품명, 설명, 가격, 재고 수량 
주문 (orders)
- 주문 id, 주문 고객, 주문 상품, 주문 수량, 주문 시각, 주문 상태

- 주문이 등록되면 최초의 주문 상태는 주문상태가 된다
- 한 번의 주문 시에 한 종류의 상품만 주문할 수 있다. 한 종류의 상품을 여러 개 주문하는 것은 가능하다.*/
use my_shop;
-- 고객 테이블
create table customers(
	customer_id  int  auto_increment primary key,  -- auto_increment: 자동 번호 부여
	c_name varchar(50) not null,                   -- varchar: 가변, char: 고정
    email varchar(100) not null unique,            -- unique: 중복 안됨
    pass varchar(255) not null,
    address varchar(200) not null,
    join_date datetime default current_timestamp   
    -- date: 날짜, datetime: 날짜/시간  default: 기본값  current_timestamp: 현재 날짜/시간
    );
-- 상품 테이블
create table products(
	product_id int auto_increment primary key,
    p_name varbinary(100) not null,
    descr text,                                    -- 긴 문자열(설명)
    price int not null,
    stock_quantity int not null default 0
    );
-- 주문테이블
create table orders(
	order_id int auto_increment primary key,
    customer_id int not null,
    product_id int not null,
    
    quantity int not null constraint chk_order_quan check(quantity >= 1),
-- constraint: 제약 조건, chk_order_quan: 이름, check(quantity >= 1): 수량이 1개 이상
    
    order_date datetime  default current_timestamp,
    o_status varchar(20) not null default '주문접수',
    
    constraint fk_orders_customers foreign key (customer_id)   -- customer_id: 외래키, fk_orders_customers: 제약조건의 이름
      references customers(customer_id)                        -- references: 참조
      on update cascade,                                       -- cascade: 부모테이블이 갱신되면 자식테이블도 같이 갱신
    
    constraint fk_orders_products foreign key (product_id)
      references products(product_id)
      on update cascade
  );
desc customers;                                    -- desc: 구조
desc products;                                     -- desc: 구조
desc orders;                                       -- desc: 구조

-- alter table: 이미 만든 테이블 구조 변경
-- 열(속성, 필드) 추가: add column
alter table customers
add column point int not null default 0;           -- 속성 추가

-- 열(속성, 필드) 병경: modify
alter table customers
modify column address varchar(300) not null;

-- 열(속성, 필드) 삭제: drop column
alter table customers
drop column point;

-- set 변경
alter table orders
alter o_status set default '주문접수 완료';

-- 이름 변경
-- alter table customers rename column (기존이름) to (바꿀이름);

-- 데이터 타입 변경
ALTER TABLE products MODIFY p_name VARCHAR(100);

-- 데이터 추가
insert into customers
(c_name, email, pass, address, join_date) values
('이순신', 'sunsin@naver.com', 'password123', '서울특별시 중구 세종대로', '2026-05-01 10:30:00'),
('세종대왕', 'sejong@naver.com', 'password456', '서울특별시 종로구 사직로', '2025-04-01'),
('장영실', 'young@naver.com', 'password789', '부산광역시 동래구 복천동', '2026-03-10');
insert into customers
(c_name, email, pass, address) values
('강감찬', 'kang@naver.com', 'password777', '인천 남동구 구월동');

insert into products
(p_name, descr, price, stock_quantity) value
('갤럭시', '최신 AI 기능이 탑재된 고성능 스마트폰', 1000000, 55);
INSERT INTO products (p_name, descr, price, stock_quantity) VALUES
('LG 그램', '초경량 디자인과 강력한 성능을 자랑하는 노트북', 500000, 35),
('아이폰', '직관적인 사용자 경험을 제공하는 스마트폰', 800000, 55),
('에어팟', '편리한 사용성의 무선 이어폰', 200000, 110),
('알뜰폰', NULL, 300000, 100);

insert into orders
(customer_id, product_id, quantity) value
(1, 1, 1);
insert into orders
(customer_id, product_id, quantity) value
(2, 2, 1), (3, 3, 1), (1, 4, 2), (2, 2, 1);
select * from customers;

-- 내용 수정
update customers set customer_id=10
where customer_id=4;                          -- 디폴드는 기본키

update customers set pass='password100'
where customer_id=10;

-- 삭제
-- delete from customers
-- where customer_id=10;

SET SQL_SAFE_UPDATES = 0; -- 안전 모드 해제 (0 = OFF)
update customers set pass='password333'
where c_name='장영실';                          -- 아니여도 가능
SET SQL_SAFE_UPDATES = 1; -- 안전 모드 설정 (1 = ON)

-- 인덱스 생성
create index i_price on products(price);
select * from products where price >= 500000;

-- view(뷰): 데이터를 따로 저장 안함, 필요한 것만 꺼내와서 사용자에게 보여줌
create view v_masking as  
select customer_id, c_name, email, join_date from customers;
select * from v_masking;
create view v_seoul as
select customer_id, c_name, address from customers where address like '%서울%'; -- 서울 포함
-- like: ~와 같다, %: 모든 문자 대체(공백포함)
select * from v_seoul;

create view v_desc as
select p_name, descr, price from products where descr like '%ai%';
select * from v_desc;

create view v_order_details as
select o.order_id, c.c_name as 고객이름, p.p_name as 상품명, o.order_date as 주문일시, o.o_status as 주문상태
from orders o
join customers c on o.customer_id = c.customer_id
join products p on o.product_id = p.product_id;
select * from v_order_details;

create view v_customers_buy as
select a.order_id as 주문번호, b.customer_id as 고객번호, b.c_name as 고객명, a.quantity as 수량
from orders a
join customers b on a.customer_id = b.customer_id;
-- 수정할 때 CREATE OR REPLACE VIEW로 수정
select * from v_customers_buy;

drop view v_masking;

select c_name, address from customers;
select * from products where price >= 700000;
select * from customers where join_date >= '2026-1-1';
select * from products where price >= 500000 and stock_quantity >= 50;
select * from products where price between 500000 and 1000000;           -- between~and: 범위
select * from products where p_name not in ('갤럭시', '아이폰', '이이폰18');   -- in: 포함(없으면 안나옴), not in: 포함 안됨(없는 것만 나옴)
select * from customers where address not like '서울특별시%';
select * from customers where c_name like '세___';                        -- 밑줄: 1개당 한 글자
select * from customers;
select * from products;
select * from orders;
select * from products where p_name like '아%';
select * from products where price < 500000 or price > 800000;
select * from products where price not between 500000 and 800000;
select * from products where p_name in ('갤럭시', '아이폰', '에어팟');

-- 정렬(order by): asc(오름차순, 기본으로 생략가능), desc(내림차순)
select * from customers order by join_date desc;
select * from products order by price asc;                                -- asc생략 가능
-- 다중 열 정렬
select * from products order by stock_quantity desc, price asc;
select * from products order by price desc limit 2;                       -- 개수 제한
select * from products order by stock_quantity asc limit 3;
select * from products order by product_id asc limit 2,2;                 -- 세번째부터 2개

-- DISTINCT(중복제거): 속성명(열) 앞에 씀
select DISTINCT customer_id from orders;
SELECT DISTINCT products FROM orders;
SELECT * FROM products WHERE descr is null;                               -- null: 알 수 없음
SELECT * FROM products WHERE descr is not null;                           -- is 뒤에 not: null값이 아닌 것
SELECT product_id, p_name, descr IS NULL FROM products;                   -- descr IS NULL: 참(null)이면 1 거짓이면 0
SELECT * FROM products ORDER BY descr ASC;                                -- null값은 크기순으로 가장 작은 값
SELECT * FROM products ORDER BY descr DESC;

-- 다중 검색
SELECT c_name, address FROM customers where c_name in 
( SELECT c_name FROM customers WHERE address like '인천%');                  -- address가 인천인 사람의 name과 address 출력
SELECT p_name, price FROM products WHERE product_id IN 
(SELECT product_id FROM orders WHERE product_id=3);                         -- product_id가 3인 상품의 이름과 가격 출력
SELECT * FROM products WHERE product_id IN (SELECT product_id FROM orders); -- orders의 product_id와 products의 product_id가 같은 상품을 출력