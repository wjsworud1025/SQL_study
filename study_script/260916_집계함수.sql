USE hyundai;

-- 4.1 ***집계함수는 /null 을 집계하지 않는다***
SELECT
    count(*),
    count(고객번호),
    COUNT(도시),
    COUNT(지역)
FROM
    고객;

-- 4.2
SELECT
    sum(마일리지),
    avg(마일리지),
    MIN(마일리지),
    MAX(마일리지)
FROM
    고객;

-- 4.3
SELECT
    sum(마일리지),
    avg(마일리지),
    MIN(마일리지),
    MAX(마일리지)
FROM
    고객
WHERE
    도시 = '서울특별시';

-- 4.4
SELECT
    도시,
    COUNT(*) AS 고객수,
    ROUND(AVG(마일리지)) AS 평균마일리지
FROM
    고객
GROUP BY
    1
ORDER BY
    ROUND(AVG(마일리지)) DESC;

-- 4.5
SELECT
    담당자직위,
    도시,
    COUNT(고객번호) AS 고객수,
    ROUND(AVG(마일리지)) AS 평균마일리지
FROM
    고객
GROUP BY
    담당자직위,
    도시
ORDER BY
    담당자직위,
    도시;

-- 4.6 HAVING = GROUP BY 절의 조건절
SELECT
    도시,
    count(고객번호) AS 고객수,
    ROUND(AVG(마일리지)) AS 평균마일리지
FROM
    고객
GROUP BY
    도시
HAVING
    COUNT(*) >= 10;

-- 4.7-1
SELECT
    도시,
    SUM(마일리지) AS 마일리지
FROM
    고객
WHERE
    고객번호 LIKE 'T%'
GROUP BY
    도시
HAVING
    SUM(마일리지) >= 1000;

-- 4.7-2
SELECT
    담당자직위,
    MAX(마일리지) AS 최대마일리지
FROM
    고객
WHERE
    도시 LIKE '%광역시'
GROUP BY
    담당자직위
HAVING
    MAX(마일리지) >= 1000;

-- 4.8
SELECT
    IFNULL(도시, '총계') AS 도시,
    COUNT(*) AS 고객수,
    ROUND(AVG(마일리지)) AS 평균마일리지
FROM
    고객
WHERE
    지역 IS NULL
GROUP BY
    도시
WITH
    ROLLUP;

-- 4.9
SELECT
    IFNULL(담당자직위, '총계') AS 담당자직위,
    도시,
    COUNT(*) AS 고객수
FROM
    고객
WHERE
    담당자직위 LIKE '마케팅%'
GROUP BY
    담당자직위,
    도시
WITH
    ROLLUP;

-- 4.10
SELECT 지역, COUNT(*) as 고객수, GROUPING(지역) as 구분
FROM 고객
WHERE 담당자직위 = '대표 이사'
GROUP BY 지역
WITH ROLLUP;

-- 4.11
SELECT GROUP_CONCAT(이름)
FROM 사원;

-- 4.13
SELECT GROUP_CONCAT(DISTINCT 지역) as 지역목록
FROM 고객

-- 4.12
SELECT 도시, GROUP_CONCAT(고객회사명) as 고객회사목록
FROM 고객
GROUP BY 도시;
