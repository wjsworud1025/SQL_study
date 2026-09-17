USE bookstore;

INSERT INTO
    book_order
VALUES
    (
        'O011',
        'BK006',
        '서준호',
        2,
        '2025-08-14',
        '2025-08-18',
        '2025-08-19'
    ),
    (
        'O012',
        'BK009',
        '한소연',
        1,
        '2025-08-15',
        '2025-08-19',
        '2025-08-20'
    ),
    (
        'O013',
        'BK001',
        '김도윤',
        3,
        '2025-08-16',
        '2025-08-20',
        '2025-08-21'
    ),
    (
        'O014',
        'BK010',
        '박지훈',
        2,
        '2025-08-17',
        '2025-08-21',
        '2025-08-27'
    ),
    (
        'O015',
        'BK003',
        '정하늘',
        1,
        '2025-08-18',
        '2025-08-22',
        '2025-08-23'
    ),
    (
        'O016',
        'BK006',
        '이수민',
        4,
        '2025-08-19',
        '2025-08-23',
        '2025-08-24'
    );

-- Q1. 전체 도서 수 세기
SELECT
    count(*) AS '전체도서수'
FROM
    book;

-- Q2. 취급 분야 수 세기
SELECT
    COUNT(DISTINCT category) AS '분야수'
FROM
    book;

-- Q3. 특정 분야 도서 수 세기
SELECT
    COUNT(*) AS 'IT도서수'
FROM
    book
WHERE
    category = 'IT';

-- Q4. 전체 재고 수량 합계
SELECT
    SUM(stock) AS '전체재고수량'
FROM
    book;

-- Q5. 재고 부족 도서의 재고 합계
SELECT
    SUM(stock) AS 재고부족합계
FROM
    book
WHERE
    stock < 10;

-- Q6. 전체 도서 평균 정가
SELECT
    ROUND(avg(price)) AS 평균정가
FROM
    book;

-- Q7. 최고가·최저가 도서 가격
SELECT
    MAX(price) AS '최고가',
    MIN(price) AS '최저가'
FROM
    book;

-- Q8. 재고 자산 총액
SELECT
    SUM(price * stock) AS 재고자산총액
FROM
    book;

-- Q9. 분야별 도서 수 집계
SELECT
    category AS 분야,
    count(*) AS 도서수
FROM
    book
GROUP BY
    category
ORDER BY
    count(*) DESC;

-- Q10. 분야별 평균 정가 집계
SELECT
    category AS 분야,
    ROUND(avg(price)) AS 평균정가
FROM
    book
GROUP BY
    category
ORDER BY
    avg(price) DESC;

-- Q11. 분야별 재고 합계 집계
SELECT
    category AS 분야,
    sum(stock) AS 재고합계
FROM
    book
GROUP BY
    category
ORDER BY
    sum(stock) DESC;

-- Q12. 분야별 최고가-최저가 격차 분석
SELECT
    category AS 분야,
    max(price) - min(price) AS 재고합계
FROM
    book
GROUP BY
    category
ORDER BY
    max(price) - min(price) DESC;

-- Q13. 2권 이상 계약된 출판사 찾기
SELECT
    publisher AS 출판사,
    count(*) AS 출간도서수
FROM
    book
GROUP BY
    publisher
ORDER BY
    count(*) DESC;

-- Q14. 평균 정가가 높은 프리미엄 분야 찾기
SELECT
    category AS 분야,
    ROUND(AVG(price)) AS 평균정가
FROM
    book
GROUP BY
    category
ORDER BY
    AVG(price) DESC;

-- Q15. 재고가 확보된 도서만 대상으로 한 분야별 평균 재고 분석
SELECT
    category AS 분야,
    ROUND(AVG(stock)) AS 평균재고
FROM
    book
WHERE
    stock >= 5
GROUP BY
    category
HAVING
    AVG(stock) >= 20
ORDER BY
    category;

-- Q16. 단독으로 존재하는 분야 찾기
SELECT
    category AS 분야,
    COUNT(*) AS 도서수
FROM
    book
GROUP BY
    category
HAVING
    COUNT(*) = 1;

-- Q17. 가격대별 도서 수와 평균 재고 통계
SELECT
    CASE
        WHEN price < 15000 THEN '저가'
        WHEN price <= 25000 THEN '중가'
        ELSE '고가'
    END AS '가격대',
    count(*) AS 도서수,
    round(avg(stock)) AS 평균재고
FROM
    book
GROUP BY
    CASE
        WHEN price < 15000 THEN '저가'
        WHEN price <= 25000 THEN '중가'
        ELSE '고가'
    END
ORDER BY
    count(*) DESC;

-- Q18. 전체 주문 현황 요약
SELECT
    count(*) AS 전체주문건수,
    sum(qty) AS 총주문수량
FROM
    book_order;

-- Q19. 재주문(반복 주문)이 발생한 도서 찾기
SELECT
    book_id AS 도서코드,
    count(order_id) AS 주문건수,
    sum(qty) AS 총주문수량
FROM
    book_order
GROUP BY
    book_id
ORDER BY
    sum(qty) DESC;

-- Q20. 배송이 느린 우려 고객 찾기
SELECT
    customer_name AS 고객명,
    count(order_id) AS 주문건수,
    ROUND(AVG(order_date - ship_date)) * -1 AS 평균배송소요일
FROM
    book_order
GROUP BY
    customer_name
ORDER BY
    AVG(order_date - ship_date);