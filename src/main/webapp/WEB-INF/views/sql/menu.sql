-- Oracle 계정 생성   spring/1234
PS C:\Windows\system32> cd \
PS C:\> docker exec -it oracle21c bash
bash-4.4$ sqlplus / as sysdba
SQL>  ALTER SESSION SET "_ORACLE_SCRIPT"=true;
SQL>  CREATE USER SPRING IDENTIFIED BY 1234;
SQL>  GRANT CONNECT, RESOURCE TO SPRING;
SQL>  ALTER USER SPRING DEFAULT TABLESPACE USERS QUOTA UNLIMITED ON USERS;

-- MENUS 테이블 생성
SQLDEVELOPER 로 접속

CREATE TABLE  MENUS 
(
	MENU_ID    VARCHAR2(6)  PRIMARY  KEY  -- 메뉴아이디   
  , MENU_NAME  VARCHAR2(30)               -- 메뉴이름
  , MENU_SEQ   NUMBER(6)                  -- 메뉴순서		
) ;

INSERT INTO  MENUS VALUES ('MENU01', 'HTML',       1);
INSERT INTO  MENUS VALUES ('MENU02', 'CSS',        2);
INSERT INTO  MENUS VALUES ('MENU03', 'JAVASCRIPT', 3);
COMMIT;

-- USERS 테이블 생성
--회원정보
-- 사용자아이디   문자(12) 기본키
-- 사용자비밀번호 문자(12) 필수
-- 사용자 이름    문자(30) 필수
-- 이메일         문자(320)
-- 포인터         숫자(8)   기본값 1000
-- 가입일         날짜      기본값 SYSDATE
CREATE TABLE TUSER 
(
    USERID    VARCHAR2(12) PRIMARY KEY
  , PASSWD    VARCHAR2(12) NOT NULL
  , USERNAME  VARCHAR2(30) NOT NULL
  , EMAIL     VARCHAR2(320)
  , UPOINT    NUMBER(8)    DEFAULT 1000
  , REGDATE   DATE         DEFAULT SYSDATE
);

-- 한줄 추가
INSERT INTO TUSER (
    USERID,
    PASSWD,
    USERNAME,
    EMAIL
) VALUES ( 
    'admin',
    '1234',
    '관리자',
    'admin@green.com'
);

-- 목록 조회 : 정렬포함
SELECT
    USERID,
    PASSWD,
    USERNAME,
    EMAIL,
    UPOINT,
    REGDATE
FROM
    TUSER
ORDER BY  REGDATE  DESC;    
    
-- 한명만 조회  - PRIMARY KEY  
SELECT
    USERID,
    PASSWD,
    USERNAME,
    EMAIL,
    UPOINT,
    REGDATE
FROM
    TUSER
WHERE
    USERID = 'admin'
;

UPDATE TUSER
SET
     PASSWD  = '1234'
    , EMAIL  = 'admin@green.com' 
    , UPOINT = UPOINT + 10
WHERE
    USERID      = 'admin'
    AND PASSWD  = '1234'
;    
COMMIT;
















