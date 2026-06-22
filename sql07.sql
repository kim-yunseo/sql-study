-- 새로운 아이디와 비밀번호 부여
CREATE USER 'test_user'@'localhost' IDENTIFIED by 'sql12345';
-- GRANT (넣고 싶은 권한, all은 모든 권한) ON (데이터베이스명.테이블명)
-- GRANT: 권한 부여, SELECT: 조회 권한, my_shop.*: my_shop데이터베이스의 모든 테이블
GRANT SELECT ON my_shop.* TO 'test_user'@'localhost';
-- 권한 새로고침
FLUSH PRIVILEGES;

-- 권한 삭제
REVOKE SELECT on my_shop.* FROM 'test_user'@'localhost';
FLUSH PRIVILEGES;

-- 권한 확인
show GRANTS FOR 'test_user'@'localhost';

-- 모든 권한 부여
GRANT all PRIVILEGES ON my_shop.* TO 'test_user'@'localhost';
FLUSH PRIVILEGES;

-- 모든 권한 삭제
REVOKE ALL PRIVILEGES ON my_shop.* from 'test_user'@'localhost';
FLUSH PRIVILEGES;

-- 다른 사용자에게도 SELECT 권한을 줄 수 있도록 허용
GRANT SELECT ON my_shop.* TO 'test_user'@'localhost' WITH GRANT OPTION;

-- 다른 권한도 회수
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'test_user'@'localhost';

-- 아이디 삭제
DROP user 'test_user'@'localhost';

SET sql_safe_updates =0; -- 수정/삭제 할 수 있도록 비활성하
START TRANSACTION; -- 취소가 가능하도록 안전구역 설정
DELETE FROM sample; -- 모든 데이터 삭제
SELECT * FROM sample;
ROLLBACK; -- 실행 취소
SELECT * FROM sample;

DELETE FROM sample;
COMMIT; -- 확정
SET sql_safe_updates =1;