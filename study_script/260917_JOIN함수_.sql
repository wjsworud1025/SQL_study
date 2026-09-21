USE HYUNDAI;

SELECT
    사원.이름 '사원명',
    부서.부서번호 '부서명_부서번호',
    부서.부서명 '부서명'
FROM
    부서,
    사원
WHERE
    이름 = '배재용';

-- 관계 따지기
#부서와 사원 테이블은 > 부서 하나에 사원 여러명 / 부서 하나에 사원 하나 / 부서 하나에 사원이 없음
#사원과 사원 테이블 > 상사도 사원, 사원 한명으로 "사원.상사번호" 를 "사원.사원번호" 조회 가능 (SELF JOIN)
#고객과 주문 테이블 > 고객 한명이 여러번 주문 가능 / 주문.고객번호 로 고객.고객번호
#사원과 주문 테이블 > 사원 한명이 여러 주문을 관리(처리) 할 수 있음 / 주문.사원번호 로 사원.사원번호
#주문은 주문세부 테이블 > 주문 하나에 세부항목이 여러개 / 주문세부,주문번호로 주문,주문번호
#제품은 주문세부 테이블 > 제품 하나가 주문세부 여러개에 포함 / 주문세부.제품번호 로 제품.제품번호
DESC 사원;

SELECT DISTINCT
    부서번호
FROM
    부서;

SELECT DISTINCT
    부서번호,
    사원번호
FROM
    사원;

UPDATE 사원
SET
    부서번호 = NULL
WHERE
    사원번호 = 'E10';

ALTER TABLE 사원
ADD CONSTRAINT FK_사원_부서 FOREIGN KEY (부서번호) REFERENCES 부서 (부서번호);

-- 사원 -- 사원
ALTER TABLE 사원
ADD CONSTRAINT FK_사원_상사 FOREIGN KEY (상사번호) REFERENCES 사원 (사원번호);

SELECT
    상사번호,
    사원번호
FROM
    사원;

UPDATE 사원
SET
    상사번호 = NULL
WHERE
    TRIM(상사번호) = '';

-- 주문 -- 고객
ALTER TABLE 주문
ADD CONSTRAINT FK_주문_고객번호 FOREIGN KEY (고객번호) REFERENCES 고객 (고객번호);

-- 주문세부 --주문
ALTER TABLE 주문세부
ADD CONSTRAINT FK_주문세부_주문번호 FOREIGN KEY (주문번호) REFERENCES 주문 (주문번호);

-- 주문세부 --제품
ALTER TABLE 주문세부
ADD CONSTRAINT FK_주문세부_제품번호 FOREIGN KEY (제품번호) REFERENCES 제품 (제품번호);

-- 5.2
SELECT
    사원.사원번호,
    사원.직위,
    부서.부서번호,
    부서.부서명
FROM
    사원 AS 사원
    JOIN 부서 AS 부서 ON 사원.부서번호 = 부서.부서번호
WHERE
    사원.이름 = '이소미';

-- 5.3
SELECT
    고객.고객번호,
    고객.담당자명,
    고객.고객회사명,
    COUNT(*) AS 주문건수
FROM
    고객 AS 고객
    JOIN 주문 AS 주문 ON 고객.고객번호 = 주문.고객번호
GROUP BY
    고객.고객번호
ORDER BY
    주문건수 DESC;

-- 5.3 NON-ANSI
SELECT
    고객.고객번호,
    고객.담당자명,
    고객.고객회사명,
    COUNT(*) AS 주문건수
FROM
    고객,
    주문
WHERE
    고객.고객번호 = 주문.고객번호
GROUP BY
    고객.고객번호
ORDER BY
    주문건수 DESC;

-- 5.4 
SELECT
    고객.고객번호,
    고객.담당자명,
    고객.고객회사명,
    SUM(단가 * 주문수량) AS 주문금액합
FROM
    고객
    JOIN 주문 ON 고객.고객번호 = 주문.고객번호
    JOIN 주문세부 ON 주문.주문번호 = 주문세부.주문번호
GROUP BY
    고객.고객번호
ORDER BY
    주문금액합 DESC;

-- 5.4 NON-ANCI
SELECT
    고객.고객번호,
    고객.담당자명,
    고객.고객회사명,
    SUM(단가 * 주문수량) AS 주문금액합
FROM
    고객,
    주문,
    주문세부
WHERE
    고객.고객번호 = 주문.고객번호
    AND 주문.주문번호 = 주문세부.주문번호
GROUP BY
    고객.고객번호
ORDER BY
    주문금액합 DESC;

-- 5.5
SELECT
    고객번호,
    담당자명,
    마일리지,
    등급.*
FROM
    고객
    CROSS JOIN 마일리지등급 AS 등급
WHERE
    담당자명 = '이은광';

-- 5.5 INNER JOIN
SELECT
    고객번호,
    담당자명,
    마일리지,
    등급.*
FROM
    고객
    JOIN 마일리지등급 AS 등급 
  ON 마일리지 >= 하한마일리지
    AND 마일리지 <= 상한마일리지
WHERE
    담당자명 = '이은광';

SELECT
    부서명,
    사원.*
FROM
    사원
    RIGHT OUTER JOIN 부서 ON 사원.부서번호 = 부서.부서번호
WHERE
    사원.부서번호 IS NULL;

SELECT
    사원.이름,
    부서.*
FROM
    사원
    LEFT OUTER JOIN 부서 ON 사원.부서번호 = 부서.부서번호
WHERE
    부서.부서번호 IS NULL;

SELECT
    사원.이름 AS 이름,
    사원.직위,
    상사.이름 AS 상사이름,
    상사.직위
FROM
    사원 AS 상사
    RIGHT OUTER JOIN 사원 ON 사원.상사번호 = 상사.상사번호
ORDER BY
    상사이름;