-- Q1. 상위 카테고리 코드가 null이 아닌 카테고리의 카테고리 코드와 카테고리명을 출력하세요. 
-- 단, 카테고리명을 기준으로 내림차순 정렬하여 출력하세요.

SELECT category_code, category_name
FROM tbl_category
WHERE ref_category_code IS NOT NULL
ORDER BY category_name DESC;


-- Q2 메뉴명에 '밥'이 포함되고, 가격이 20,000원 이상 30,000원 이하인 메뉴의 메뉴명과 가격을 출력하세요.

SELECT menu_name, menu_price
FROM tbl_menu
WHERE menu_name LIKE '%밥%'
  AND menu_price BETWEEN 20000 AND 30000;

-- Q3 가격이 10,000원 미만이거나, 메뉴명에 김치가 포함되는 메뉴의 모든 컬럼을 출력하세요.
-- 단, 가격을 기준으로 오름차순 정렬하고, 추가로 메뉴명을 기준으로 내림차순 정렬하여 출력하세요.

SELECT *
FROM tbl_menu
WHERE menu_price < 10000
  AND menu_name LIKE '%김치%'
ORDER BY menu_price ASC, menu_name DESC;

