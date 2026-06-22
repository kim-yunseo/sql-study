-- 산술연산자
SELECT p_name, price, stock_quantity, price*stock_quantity as 재고금액 FROM products;
SELECT p_name, price, price+3000 as 실제_구매금액 FROM products;
SELECT p_name, price, price/10 as `월 납부액` FROM products;           -- 백틱(`)

-- 문자열 함수
-- concat: 문자 연결
SELECT c_name, email FROM customers;
SELECT concat(c_name, '(', email, ')') as `이름과 메일` FROM customers;
SELECT email, upper(email) as 대문자메일 FROM customers;
SELECT email, lower(email) as 메일 FROM customers;
SELECT c_name, char_length(c_name) as 글자수, length(c_name) as 바이트수 FROM customers;
SELECT p_name, ifnull(descr, '상품설명없음') as 설명 FROM products;        -- ifnull: null값에 대입
SELECT email, substring_index(email, '@', 1) as 아이디 FROM customers;  -- substring: 분활 1:왼쪽 -1:오른쪽