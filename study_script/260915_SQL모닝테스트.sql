USE bookstore;

SELECT
    *
FROM
    book;

SELECT
    title AS '도서명',
    author AS '작가',
    price AS '판매가'
FROM
    book;

SELECT
    title AS '도서명',
    price AS '판매가',
    ROUND(price * (1 - discount_rate / 100)) AS '할인가'
FROM
    book;

SELECT
    title AS '도서명',
    author AS '작가',
    price AS '판매가'
FROM
    book
WHERE
    price >= 20000;

SELECT
    title AS '도서명',
    author AS '작가',
    price AS '판매가'
FROM
    book
WHERE
    category = 'IT';

SELECT
    title AS '도서명',
    author AS '작가',
    price AS '판매가'
FROM
    book
WHERE
    publisher = '비즈니스북스';

SELECT
    title AS '도서명',
    stock AS '재고수량'
FROM
    book
ORDER BY
    stock;

SELECT
    title AS '도서명',
    price AS '판매가'
WHERE
    category = '에세이'
ORDER BY
    2 DESC;
FROM
    book

SELECT DISTINCT
    category
FROM
    book
ORDER BY
    category;

SELECT
    title AS '도서명',
    author AS '저자',
    ROUND(price * (1 - discount_rate / 100)) AS '추천가'
FROM
    book
WHERE
    stock >= 5
    AND ROUND(price * (1 - discount_rate / 100)) <= 15000
ORDER BY
    3;