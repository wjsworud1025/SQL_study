-- 스키마를 통한 TABLE 생성
USE bookstore;

CREATE TABLE book_order (
    order_id VARCHAR(10) PRIMARY KEY,
    book_id VARCHAR(10),
    customer_name VARCHAR(30),
    qty INT,
    order_date DATE,
    request_date DATE,
    ship_date DATE,
    FOREIGN KEY (book_id) REFERENCES book (book_id)
);

-- 1 도서명 미리보기(Preview) 만들기
SELECT
    title AS '도서명',
    concat(left(title, 6), '...') AS '미리보기'
FROM
    book;

-- 2 도서코드 표기 형식 바꾸기
SELECT
    book_id AS '도서코드',
    concat(left(book_id, 2), '-', right(book_id, 3)) AS '신규도서코드'
FROM
    book;

-- 3 저자명 마스킹(개인정보 보호) 처리
SELECT
    author AS '저자',
    concat(
        left(author, 1),
        REPEAT ('*', char_length(author) -1)
    ) AS '저자 마스킹'
FROM
    book;

-- 4 실판매가 100원 단위로 절사하기
SELECT
    title AS '도서명',
    price AS '정가',
    discount_rate AS '할인율',
TRUNCATE (price * (1 - discount_rate / 100), -2) AS '할인가'
FROM
    book;

-- 5 CASE문으로 재고 등급 분류하기
SELECT
    title AS '도서명',
    stock AS '재고수량',
        CASE
            WHEN stock < 5 THEN '품절임박'
            WHEN stock >= 30 THEN '충분'
            ELSE '보통'
        END AS '재고등급'
FROM
    book
ORDER BY
    stock;

-- 6 CASE문으로 가격대 등급 나누기
SELECT
    category AS '분야',
    title AS '도서명',
    price AS '정가',
        CASE
            WHEN price < 15000 THEN '저가'
            WHEN price >= 25000 THEN '중가'
            ELSE '고가'
        END AS '가격대'
FROM
    book
ORDER BY
    category,
    price DESC;

-- 7 출간일로 분기·요일 정보 뽑아내기
SELECT
    title AS '도서명',
    pub_date AS '출간일',
    CONCAT(QUARTER(pub_date), 'Q') AS '출간분기',
    MONTHNAME(pub_date) AS '출간월',
        CASE WEEKDAY(pub_date)
            WHEN 0 THEN '월요일'
            WHEN 1 THEN '화요일'
            WHEN 2 THEN '수요일'
            WHEN 3 THEN '목요일'
            WHEN 4 THEN '금요일'
            WHEN 5 THEN '토요일'
            ELSE '일요일'
        END AS '출간요일'
FROM
    book;

-- 8 출간 후 경과일수로 장기 재고 찾기
SELECT
    title AS '도서명',
    pub_date AS '출간일',
        CASE
            WHEN DATEDIFF(now(), pub_date) >= 1000 THEN '구간도서'
            ELSE '일반도서'
        END AS '구간도서구분'
FROM
    book
ORDER BY
    pub_date;

-- 9 출간 1000일 기념일 계산하기
SELECT
    title AS '도서명',
    pub_date AS '출간일',
    ADDDATE(pub_date, 1000) AS '출간 1000일째'
FROM
    book
ORDER BY
    pub_date DESC;

-- 10 [종합] 배송 지연 주문 찾아내기
SELECT Order_id as '주문번호', book_id as '도서코드', customer_name as '고객명', request_date as '요청일', ship_date as '발송일'
, CASE
    WHEN request_date - ship_date <= -3 THEN '지연'
    ELSE '정상 발송' END
  as '지연 배송'
  FROM book_order
ORDER BY request_date - ship_date;
