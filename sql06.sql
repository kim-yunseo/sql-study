CREATE DATABASE db_ex;
CREATE TABLE 학생(
학번 INT PRIMARY KEY, 
이름 VARCHAR(30) NOT NULL, 
학과코드 VARCHAR(30), 
선배 INT, 
성적 INT
);
CREATE TABLE 학과(
학과코드 VARCHAR(30) PRIMARY KEY,
학과명 VARCHAR(50) NOT NULL
);
CREATE TABLE 성적등급(
등급 CHAR PRIMARY KEY,
최저 INT NOT NULL,
최고 INT NOT NULL
);

-- 학생 데이터 
INSERT INTO 학생 VALUES (15, '한다맨', 'com', NULL, 83);
INSERT INTO 학생 VALUES (16, '이서영', 'han', NULL, 96);
INSERT INTO 학생 VALUES (17, '장효정', 'com', 15, 95);
INSERT INTO 학생 VALUES (19, '주연국', 'han', 16, 75);
INSERT INTO 학생 VALUES (37, '신동진', null, 17, 55);

-- 학과 데이터 
INSERT INTO 학과 VALUES ('com', '컴퓨터');
INSERT INTO 학과 VALUES ('han', '국어');
INSERT INTO 학과 VALUES ('eng', '영어');


-- 성적 데이터
INSERT INTO 성적등급 VALUES ('A',90,100);
INSERT INTO 성적등급 VALUES ('B',80,89);
INSERT INTO 성적등급 VALUES ('C',60,79);
INSERT INTO 성적등급 VALUES ('D',0,59);
SELECT * FROM 학생;
SELECT * FROM 학과;
SELECT * FROM 성적등급;

-- INNER JOIN
-- 1. EQUI JOIN --
-- where 절
SELECT 학번, 이름, 학생.학과코드, 학과명 
FROM 학생, 학과 
WHERE 학생.학과코드 = 학과.학과코드;
-- natural join: 속성과 도메인이 같은 속성을 연결
SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
NATURAL JOIN 학과;
-- join using
SELECT 학번, 이름, 학생.학과코드, 학과명 
FROM 학생 
JOIN 학과 
USING(학과코드);
-- 2. NON-EQUI --
SELECT 학번, 이름, 성적, 등급
FROM 학생, 성적등급
WHERE 학생.성적
BETWEEN 성적등급.최저
AND 성적등급.최고;

-- OUTER JOIN
-- 1. LEFT OUTER JOIN: 왼쪽은 전부 다 오른쪽은 학과코드가 같은 것만 추출
SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
LEFT OUTER JOIN 학과
ON 학생.학과코드 = 학과.학과코드;
-- -------------------오라클 버전---------------------------
-- SELECT 학번, 이름, 학생.학과코드, 학과명
-- FROM 학생, 학과
-- WHERE 학생.학과코드 = 학과.학과코드(+);  -- 왼쪽은 추가할 수 없고 오른쪽은 추가할 수 있다
-- ---------------------------------------------------------
-- 2. RIGHT OUTER JOIN: 오른쪽은 전부 다 왼쪽은 학과코드가 같은 것만 추출
SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
RIGHT OUTER JOIN 학과
ON 학생.학과코드 = 학과.학과코드;
-- -------------------오라클 버전---------------------------
-- SELECT 학번, 이름, 학생.학과코드, 학과명
-- FROM 학생, 학과
-- WHERE 학생.학과코드(+) = 학과.학과코드;  -- 오른쪽은 추가할 수 없고 왼쪽은 추가할 수 있다
-- ---------------------------------------------------------
SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
LEFT OUTER JOIN 학과
ON 학생.학과코드 = 학과.학과코드
UNION
SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
RIGHT OUTER JOIN 학과
ON 학생.학과코드 = 학과.학과코드;

-- SELF JOIN: 같은 테이블에서 2개의 속성을 연결하여 EQUI JOIN하는 방법
SELECT a.학번, a.이름, b.이름 as 선배
FROM 학생 a JOIN 학생 b
on a.선배=b.학번;
-- a는 후배, b는 선배 테이블