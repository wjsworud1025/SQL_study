USE bookstore;

-- Q1. 주문-도서 기본 연결(INNER JOIN)
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    B.title AS 도서명,
    O.qty AS 수량
FROM
    book_order AS O
    JOIN book AS B ON O.book_id = B.book_id;

-- Q2. 주문별 도서 정가 확인
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    B.title AS 도서명,
    B.price AS 정가
FROM
    book_order AS O
    JOIN book AS B ON O.book_id = B.book_id;

-- Q3. IT 분야 도서 주문만 조회
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    B.title AS 도서명,
    B.category AS 분야
FROM
    book_order AS O
    JOIN book AS B ON O.book_id = B.book_id;

-- Q4. 주문별 결제금액 계산
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    B.title AS 도서명,
    (B.price * O.qty) AS 결제금액
FROM
    book_order AS O
    JOIN book AS B ON O.book_id = B.book_id;

-- Q5. 결제금액이 높은 주문 순위
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    B.title AS 도서명,
    (B.price * O.qty) AS 결제금액
FROM
    book_order AS O
    JOIN book AS B ON O.book_id = B.book_id
ORDER BY
    분야 DESC;

-- Q6. 고객 등급 정보와 주문 연결
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    C.grade AS 등급,
    O.qty AS 수량
FROM
    book_order AS O
    JOIN customer AS C ON O.customer_name = C.customer_name;

-- Q7. VIP 고객의 주문만 조회
SELECT
    O.order_id AS 주문번호,
    O.customer_name AS 고객명,
    C.grade AS 등급,
    O.qty AS 수량
FROM
    book_order AS O
    JOIN customer AS C ON O.customer_name = C.customer_name
WHERE
    C.grade = 'VIP';

-- Q8. 3개 테이블 연결 - 고객·주문·도서 통합 조회
SELECT
    O.customer_name AS 고객명,
    C.grade AS 등급,
    B.title AS 도서명,
    B.category AS 분야,
    O.qty AS 수량
FROM
    book_order AS O
    JOIN customer AS C ON O.customer_name = C.customer_name
    JOIN book AS B ON O.book_id = B.book_id
WHERE
    C.grade = 'VIP';

-- Q9. VIP 고객의 IT 도서 구매 내역
SELECT DISTINCT
    O.customer_name AS 고객명,
    C.grade AS 등급,
    B.title AS 도서명,
    B.category AS 분야
FROM
    book_order AS O
    JOIN customer AS C ON O.customer_name = C.customer_name
    JOIN book AS B ON O.book_id = B.book_id
WHERE
    C.grade = 'VIP'
    AND B.category = 'IT';

-- Q10. 고객별 결제금액 높은 순 종합 조회
SELECT
    O.customer_name AS 고객명,
    B.title AS 도서명,
    ROUND(O.qty * B.price * (1 - B.discount_rate / 100)) AS 결제금액
FROM
    book_order AS O
    JOIN book AS B ON O.book_id = B.book_id
    JOIN customer AS C ON O.customer_name = C.customer_name
ORDER BY
    결제금액 DESC;

-- Q11. 한 번도 주문되지 않은 도서 찾기
SELECT
    b.book_id AS 도서코드,
    b.title AS 도서명
FROM
    book AS b
    LEFT JOIN book_order AS o ON o.book_id = b.book_id
WHERE
    o.book_id IS NULL;

-- Q12. 한 번도 주문하지 않은 고객 찾기
SELECT
    C.customer_id AS 고객코드,
    C.customer_name AS 고객이름
FROM
    customer AS C
    LEFT JOIN book_order AS O ON C.customer_name = O.customer_name
WHERE
    O.customer_name IS NULL;

-- Q13. 도서별 주문건수(0건 포함) 집계
SELECT
    B.title AS 도서명,
    count(O.book_id) AS 주문건수
FROM
    book AS B
    LEFT JOIN book_order AS O ON B.book_id = O.book_id
GROUP BY
    O.book_id,
    B.title
ORDER BY
    주문건수;

-- Q14. 재고만 쌓여있는 미판매 도서 찾기
SELECT
    B.title AS `도서명`,
    COALESCE(SUM(O.qty), 0) AS `총주문수량`
FROM
    book AS B
    LEFT JOIN book_order AS O ON B.book_id = O.book_id
GROUP BY
    B.book_id,
    B.title
HAVING
    COALESCE(SUM(O.qty), 0) = 0;

-- Q15. 분야별 총 판매 수량
SELECT
    b.category AS 분야,
    sum(o.qty) AS 총주문수량
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
GROUP BY
    b.category
ORDER BY
    총주문수량 DESC;

-- Q16. 주력 판매 분야 선정(HAVING)
SELECT
    b.category AS 분야,
    sum(o.qty) AS 총주문수량
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
GROUP BY
    b.category
HAVING
    총주문수량 >= 5
ORDER BY
    총주문수량 DESC;

-- Q17. 고객별 총 결제금액 집계
SELECT
    o.customer_name AS 고객명,
    sum(b.price * o.qty) AS 총결제금액
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    o.customer_name
ORDER BY
    총결제금액 DESC;

-- Q18. 우수 고객(고액 결제) 선정
SELECT
    o.customer_name AS 고객명,
    sum(b.price * o.qty) AS 총결제금액
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    o.customer_name
HAVING
    총결제금액 >= 50000
ORDER BY
    총결제금액 DESC;

-- Q19. 출판사별 판매 실적
SELECT
    b.publisher 출판사,
    sum(o.qty) AS 판매수량합계
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
GROUP BY
    출판사
ORDER BY
    판매수량합계 DESC;

-- Q20. 등급별 구매력 비교
SELECT
    c.grade 등급,
    count(o.order_id) AS 총주문건수,
    sum(o.qty) AS 총주문수량
FROM
    book_order AS o
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    grade;

-- Q21. 요일별 주문 패턴 분석
SELECT
    CASE WEEKDAY(order_date)
        WHEN 0 THEN '월요일'
        WHEN 1 THEN '화요일'
        WHEN 2 THEN '수요일'
        WHEN 3 THEN '목요일'
        WHEN 4 THEN '금요일'
        WHEN 5 THEN '토요일'
        WHEN 6 THEN '일요일'
    END AS 요일,
    count(order_id) AS 주문건수
FROM
    book_order
GROUP BY
    WEEKDAY(order_date)
ORDER BY
    count(order_id) DESC;

-- Q22. 가격대별 주문 선호도 분석
SELECT
    CASE
        WHEN price < 15000 THEN '저가'
        WHEN price <= 25000 THEN '중가'
        ELSE '고가'
    END AS 가격대,
    count(o.order_id) AS 주문건수
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
GROUP BY
    가격대
ORDER BY
    주문건수 DESC;

-- Q23. 등급별 평균 결제금액 비교
SELECT
    c.grade AS 등급,
    round(avg(b.price * o.qty)) AS 평균결제금액
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    등급
ORDER BY
    평균결제금액 DESC;

-- Q24. 배송 지연 주문 상세 확인
SELECT
    o.customer_name AS 고객명,
    b.title AS 도서명,
    DATEDIFF(o.ship_date, o.request_date) AS 지연일수
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
WHERE
    DATEDIFF(o.ship_date, o.request_date) >= 3
ORDER BY
    지연일수 DESC;

-- Q25. 재고 소진이 필요한 미판매 도서(자산가치 포함)
SELECT
    b.title AS 도서명,
    b.stock AS 재고수량,
    IFNULL(sum(o.qty), 0) AS 총판매수량
FROM
    book AS b
    LEFT JOIN book_order AS o ON b.book_id = o.book_id
GROUP BY
    b.book_id
HAVING
    총판매수량 = 0
ORDER BY
    재고수량 DESC;

-- Q26. 고객별 구매 분야 다양성 분석
SELECT
    o.customer_name AS 고객명,
    count(DISTINCT b.category) AS 구매분야수
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    o.customer_name
ORDER BY
    구매분야수 DESC;

-- Q27. 다분야 구매 고객(취향이 폭넓은 고객) 선별
SELECT
    o.customer_name AS 고객명,
    count(DISTINCT b.category) AS 구매분야수
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    o.customer_name
HAVING
    구매분야수 >= 2;

-- Q28. [종합] 고객별 주문 요약 리포트
SELECT
    o.customer_name AS 고객명,
    c.grade AS 등급,
    count(o.order_id) AS 총주문건수,
    sum(o.qty * b.price) AS 총결제금액,
    round(avg(o.qty * b.price)) AS 평균결제금액
FROM
    book AS b
    JOIN book_order AS o ON b.book_id = o.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    o.customer_name,
    c.grade
ORDER BY
    총결제금액 DESC;

-- Q29. [종합] 미판매 재고 자산 총액 산출
SELECT
    sum(b.price * b.stock) AS 미판매재고자산
FROM
    book AS b
    LEFT JOIN book_order AS o ON b.book_id = o.book_id
WHERE
    o.order_id is null;

-- Q30. [종합] 등급×분야 교차 매출 분석
SELECT
    c.grade AS 등급,
    b.category AS 분야,
    round(SUM(o.qty * b.price)) AS 총결제금액
FROM
    book_order AS o
    JOIN book_data AS b ON o.book_id = b.book_id
    JOIN customer AS c ON o.customer_name = c.customer_name
GROUP BY
    c.grade,
    b.category
ORDER BY
    등급,
    총결제금액 DESC;