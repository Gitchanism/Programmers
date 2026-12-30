/*
- 날짜 조건 절이 들어와야 할 때 TO_CHAR 함수를 사용하기보다
  인덱스를 활용하기 위해서 비교 연산자와 DATE 타입을 사용하여 준다.

- 대여 기록의 차 ID를 가져오기보다 차 명단의 차 ID를 가져오게 되면
  DISTINCT를 사용할 일이 없다.
  
- SELECT 절에는 A 테이블 컬럼만 있고, B 테이블은 필터링용으로만 쓰일 때
  EXISTS 연산자를 활용하여 준다.
    EXISTS 연산자는 값이 있다면 TRUE를 반환하고, 아니라면 FALSE를 반환한다.

1. 결과로 보고 싶은 건 '차량 정보' (C)
SELECT C.CAR_ID
FROM CAR_RENTAL_COMPANY_CAR C
WHERE C.CAR_TYPE = '세단'
  2. '10월 대여 이력' (H)이 존재하는지만 확인
  AND EXISTS (
      SELECT 1
      FROM CAR_RENTAL_COMPANY_RENTAL_HISTORY H
      3. 바깥 테이블(C)과 안쪽 테이블(H) 연결 + 추가 조건
      WHERE H.CAR_ID = C.CAR_ID
        AND H.START_DATE >= DATE '2022-10-01'
        AND H.START_DATE < DATE '2022-11-01'
  );
*/

SELECT DISTINCT H.CAR_ID
FROM CAR_RENTAL_COMPANY_RENTAL_HISTORY H
     LEFT JOIN CAR_RENTAL_COMPANY_CAR C
     ON H.CAR_ID = C.CAR_ID
WHERE C.CAR_TYPE = '세단' AND TO_CHAR(H.START_DATE, 'YYYY-MM') = '2022-10'
ORDER BY H.CAR_ID DESC
;