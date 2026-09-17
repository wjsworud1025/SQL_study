USE hyundai;

-- 2-5
SELECT
    *
FROM
    고객
LIMIT
    3;

-- 2.6
SELECT
    *
FROM
    고객
ORDER BY
    마일리지 DESC
LIMIT
    3;

-- 2.7
SELECT DISTINCT
    도시
FROM
    고객;

-- 2.8
SELECT
    23 + 5 AS 더하기,
    23 - 5 AS 빼기,
    23 / 5 AS 실수나누기,
    23 div 5 AS 정수나누기,
    23 mod 5 AS 나머지1,
    23 % 45 AS 나머지2;

-- 2.9
SELECT
    23 >= 5,
    23 <= 5,
    23 < 5,
    23 > 5,
    23 = 5,
    23 != 5,
    23 <> 5;

-- 2.10
SELECT
    *
FROM
    고객
WHERE
    담당자직위 <> '대표이사';

-- 2.11
SELECT
    *
FROM
    고객
WHERE
    도시 = '부산광역시'
    AND 마일리지 < 1000;

-- 2.12/union
SELECT
    고객번호,
    담당자명,
    마일리지,
    도시
FROM
    고객
WHERE
    도시 = '부산광역시'
UNION
SELECT
    고객번호,
    담당자명,
    마일리지,
    도시
FROM
    고객
WHERE
    마일리지 < 1000
ORDER BY
    1;

-- 2.12/or
SELECT
    고객번호,
    담당자명,
    마일리지,
    도시
FROM
    고객
WHERE
    도시 = '부산광역시'
    OR 마일리지 < 1000
ORDER BY
    1;

-- 2.13 <빈문자열과 /null은 다른 값임을 기억할 것>
SELECT
    *
FROM
    고객
WHERE
    지역 is null;

-- 2.13 / 빈문자열을 /null로 업데이트
UPDATE 고객
SET
    지역 = NULL
WHERE
    지역 = '';

-- 2.14 / or
SELECT
    고객번호,
    담당자명,
    담당자직위
FROM
    고객
WHERE
    담당자직위 = '영업 과장'
    OR 담당자직위 = '마케팅 과장';

-- 2.14 / in <조건이 여러개 있어도 ','로 쉽게 연결>
SELECT
    고객번호,
    담당자명,
    담당자직위
FROM
    고객
WHERE
    담당자직위 IN ('영업 과장', '마케팅 과장');

-- 2.15
SELECT
    담당자명,
    마일리지
FROM
    고객
WHERE
    마일리지 >= 100000
    AND 마일리지 <= 200000;

-- 2.15 / BETWEEN 연산자
SELECT
    담당자명,
    마일리지
FROM
    고객
WHERE
    마일리지 BETWEEN 100000 AND 200000;

-- 2.16 
SELECT
    *
FROM
    고객
WHERE
    도시 like '%광역시'
    AND (
        고객번호 like '__C%'
        OR 고객번호 like '_C%'
    );

-- Q1
SELECT
    *
FROM
    고객
WHERE
    도시 like '서울%'
    AND 마일리지 BETWEEN 15000 AND 20000;

-- Q2
SELECT DISTINCT
    지역,
    도시
FROM
    고객
ORDER BY
    1;

-- Q3
SELECT
    *
FROM
    고객
WHERE
    도시 IN ('춘천시', '과천시', '광명시')
    AND (
        담당자직위 like '%이사'
        OR 담당자직위 like '%사원'
    );

-- Q4
SELECT
    *
FROM
    고객
WHERE
    도시 NOT like '%광역시'
    AND 도시 NOT like '%특별시'
ORDER BY
    마일리지 DESC
LIMIT
    3;

-- Q5
SELECT
    *
FROM
    고객
WHERE
    담당자직위 <> '대표 이사'
    AND 지역 NOT like 'null';

-- 3.1
SELECT
    char_length('hello'),
    length('hello'),
    char_length('안녕'),
    length('안녕');

-- 3.2
SELECT
    concat('DREAMS', 'COME', 'TRUE'),
    concat_ws('-', '2023', '01', '29');

-- 3.3
SELECT
    left('SQL 완전정복', 3),
    right('SQL 완전정복', 4),
    substr('SQL 완전정복', 2, 5),
    substr('SQL 완전정복', 2);

-- 3.4
SELECT
    substring_index('서울시 동작구 흑석로', ' ', 2),
    substring_index('서울시 동작구 흑석로', ' ', -2);

-- 3.5
SELECT
    lpad('SQL', 10, '#'),
    rpad('SQL', 5, '*');

-- 3.6
SELECT
    length(ltrim(' SQL ')),
    length(rtrim(' SQL ')),
    length(trim(' SQL '));

-- 3.7
SELECT
    trim(
        BOTH 'abc'
        FROM
            'abcSQLabcabc'
    ),
    trim(
        LEADING 'abc'
        FROM
            'abcSQLabcabc'
    ),
    trim(
        TRAILING 'abc'
        FROM
            'abcSQLabcabc'
    );

-- 3.8
SELECT
    field('JAVA', 'SQL', 'JAVA', 'C'),
    find_in_set('JAVA', 'SQL,JAVA,C'),
    instr('네 인생을 살아라', '인생'),
    locate('인생', '네 인생을 살아라');