USE hyundai;

-- Q1
SELECT
    COUNT(도시) AS 도시,
    count(DISTINCT 도시) AS 중복제외
FROM
    고객;

-- Q2
SELECT
    LEFT(주문일, 4) AS '주문년도',
    COUNT(주문일) AS 주문건수
FROM
    주문
GROUP BY
    LEFT(주문일, 4);

-- Q3
SELECT
    YEAR(주문일) AS `주문년도`,
    QUARTER(주문일) AS `분기`,
    COUNT(*) AS `주문건수`
FROM
    주문
GROUP BY
    YEAR(주문일),
    QUARTER(주문일)
WITH
    ROLLUP;

-- Q4
SELECT
    MONTH(주문일) AS 주문월,
    COUNT(*) AS 주문건수
FROM
    주문
WHERE
    요청일 < 발송일
GROUP BY
    MONTH(주문일)
ORDER BY
    MONTH(주문일);

-- Q5
SELECT
    제품명,
    SUM(재고) AS 재고합
FROM
    제품
WHERE
    제품명 LIKE '%아이스크림'
GROUP BY
    제품명;

-- Q6
SELECT
    CASE
        WHEN 마일리지 >= 50000 THEN 'VIP고객'
        ELSE '일반고객'
    END AS 마일리지등급,
    COUNT(*) AS 고객수,
    ROUND(AVG(마일리지)) AS 평균마일리지
FROM
    고객
GROUP BY
    CASE
        WHEN 마일리지 >= 50000 THEN 'VIP고객'
        ELSE '일반고객'
    END;