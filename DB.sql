--Step 1: Run the below syntax to create the database

--  set the Role
USE ROLE accountadmin;

--  set the Warehouse
USE WAREHOUSE compute_wh;

--  create the Database
CREATE OR REPLACE DATABASE BANK;


--Step 2: Create tables and Insert Data into them

--  create the tables customer
CREATE TABLE customer
   (
       custid VARCHAR(6),
       fname VARCHAR(30),
       mname VARCHAR(30),
       ltname VARCHAR(30),
       city VARCHAR(15),
       mobileno VARCHAR(10),
       occupation VARCHAR(10),
       dob DATE  
   ); 

--  create the tables branch
 CREATE TABLE branch
   (
    bid VARCHAR(6),
    bname VARCHAR(30),
    bcity VARCHAR(30)
   );


--  create the tables account
CREATE TABLE account
   (
      acnumber VARCHAR(6),
      custid  VARCHAR(6),
      bid VARCHAR(6),
      opening_balance INT,
      aod DATE,
      atype VARCHAR(10),
      astatus VARCHAR(10)
    );

--  create the tables trandetails
CREATE TABLE trandetails
    (   
     tnumber VARCHAR(6),
     acnumber VARCHAR(6),
     dot DATE,
     medium_of_transaction VARCHAR(20),
     transaction_type VARCHAR(20),
     transaction_amount INT 
    );

--  create the tables loan
CREATE TABLE loan
   (
   
    custid VARCHAR(6),
    bid VARCHAR(6),
    loan_amount INT
   );

--Records for the bank customers

INSERT INTO customer VALUES('C00001','Ramesh','Chandra','Sharma','Delhi','9543198345','Service','1976-12-06');
INSERT INTO customer VALUES('C00002','Avinash','Sunder','Minha','Delhi','9876532109','Service','1974-10-16');
INSERT INTO customer VALUES('C00003','Rahul',null,'Rastogi','Delhi','9765178901','Student','1981-09-26');
INSERT INTO customer VALUES('C00004','Parul',null,'Gandhi','Delhi','9876532109','Housewife','1976-11-03');
INSERT INTO customer VALUES('C00005','Naveen','Chandra','Aedekar','Mumbai','8976523190','Service','1976-09-19');
INSERT INTO customer VALUES('C00006','Chitresh',null,'Barwe','Mumbai','7651298321','Student','1992-11-06');
INSERT INTO customer VALUES('C00007','Amit','Kumar','Borkar','Mumbai','9875189761','Student','1981-09-06');
INSERT INTO customer VALUES('C00008','Nisha',null,'Damle','Mumbai','7954198761','Service','1975-12-03');
INSERT INTO customer VALUES('C00009','Abhishek',null,'Dutta','Kolkata','9856198761','Service','1973-05-22');
INSERT INTO customer  VALUES('C00010','Shankar',null,'Nair','Chennai','8765489076','Service','1976-07-12');

--Records for the bank branches

INSERT INTO branch VALUES('B00001','Asaf ali road','Delhi');
INSERT INTO branch VALUES('B00002','New delhi main branch','Delhi');
INSERT INTO branch VALUES('B00003','Delhi cantt','Delhi');
INSERT INTO branch VALUES('B00004','Jasola','Delhi');
INSERT INTO branch VALUES('B00005','Mahim','Mumbai');
INSERT INTO branch VALUES('B00006','Vile parle','Mumbai');
INSERT INTO branch VALUES('B00007','Mandvi','Mumbai');
INSERT INTO branch VALUES('B00008','Jadavpur','Kolkata');
INSERT INTO branch VALUES('B00009','Kodambakkam','Chennai');

--Records for account master

INSERT INTO account VALUES('A00001','C00001','B00001',1000,'2012-12-15','Saving','Active');
INSERT INTO account VALUES('A00002','C00002','B00001',1000,'2012-06-12','Saving','Active');
INSERT INTO account VALUES('A00003','C00003','B00002',1000,'2012-05-17','Saving','Active');
INSERT INTO account VALUES('A00004','C00002','B00005',1000,'2013-01-27','Saving','Active');
INSERT INTO account VALUES('A00005','C00006','B00006',1000,'2012-12-17','Saving','Active');
INSERT INTO account VALUES('A00006','C00007','B00007',1000,'2010-08-12','Saving','Suspended');
INSERT INTO account VALUES('A00007','C00007','B00001',1000,'2012-10-02','Saving','Active');
INSERT INTO account VALUES('A00008','C00001','B00003',1000,'2009-11-09','Saving','Terminated');
INSERT INTO account VALUES('A00009','C00003','B00007',1000,'2008-11-30','Saving','Terminated');
INSERT INTO account VALUES('A00010','C00004','B00002',1000,'2013-03-01','Saving','Active');

--Records for transaction details

INSERT INTO trandetails VALUES('T00001','A00001','2013-01-01','Cheque','Deposit',2000);
INSERT INTO trandetails VALUES('T00002','A00001','2013-02-01','Cash','Withdrawal',1000);
INSERT INTO trandetails VALUES('T00003','A00002','2013-01-01','Cash','Deposit',2000);
INSERT INTO trandetails VALUES('T00004','A00002','2013-02-01','Cash','Deposit',3000);
INSERT INTO trandetails VALUES('T00005','A00007','2013-01-11','Cash','Deposit',7000);
INSERT INTO trandetails VALUES('T00006','A00007','2013-01-13','Cash','Deposit',9000);
INSERT INTO trandetails VALUES('T00007','A00001','2013-03-13','Cash','Deposit',4000);
INSERT INTO trandetails VALUES('T00008','A00001','2013-03-14','Cheque','Deposit',3000);
INSERT INTO trandetails VALUES('T00009','A00001','2013-03-21','Cash','Withdrawal',9000);
INSERT INTO trandetails VALUES('T00010','A00001','2013-03-22','Cash','Withdrawal',2000);
INSERT INTO trandetails VALUES('T00011','A00002','2013-03-25','Cash','Withdrawal',7000);
INSERT INTO trandetails VALUES('T00012','A00007','2013-03-26','Cash','Withdrawal',2000);

--Records for loan details

INSERT INTO loan VALUES('C00001','B00001',100000);
INSERT INTO loan VALUES('C00002','B00002',200000);
INSERT INTO loan VALUES('C00009','B00008',400000);
INSERT INTO loan VALUES('C00010','B00009',500000);
INSERT INTO loan VALUES('C00001','B00003',600000);
INSERT INTO loan VALUES('C00002','B00001',600000);



--Simple Questions:-

-- 1st Question:-
select CUSTID, FNAME, DOB
from customer 
order by 
    EXTRACT(year from DOB),
    FNAME;

-- 2nd Question:-
select CUSTID,FNAME,
coalesce(MNAME,LTNAME) as Cust_Name
from customer;

-- 3rd Question:-
select 
a.ACNUMBER as Account_Number,
c.custid as Customer_Number,
c.FNAME as First_Name,
c.LTNAME as Last_Name,
a.AOD as Account_Opening_Date
from customer c
join account a
on c.custid=a.custid;

-- 4th Question:-
select
count(custid) as Cust_Count
from customer
where CITY='Delhi';

-- 5th Question:-
select
c.Custid,
c.FNAME,
a.ACNUMBER
from customer as c
join account as a
on c.custid=a.custid
where (EXTRACT(Day from a.AOD))>15;

--6th Question:-
select 
c.FNAME,
c.CITY,
a.ACNUMBER
from customer c
join Account a
on c.custid=a.custid
where c.Occupation not in ('Business','Service','Student');

--7th Question:-
select
BCITY,
count(BID) as Count_Branch
from Branch
group by BCITY;

--8th Question:-
select
a.ACNUMBER as Account_Id,
c.FNAME as First_Name,
c.LTNAME as Last_Name
from customer c
join account a
on c.custid=a.custid
where a.ASTATUS='Active';

--9th Question:-
select
c.custid as Customer_Number,
c.FNAME as First_Name,
l.BID as Branch_ID,
l.LOAN_AMOUNT
from customer c
join LOAN as l
on c.custid=l.custid;


--10th Question:-
select
a.CUSTID as Customer_Number,
CASE
    WHEN C.MNAME IS NOT NULL
    THEN CONCAT(FNAME, ' ',MNAME,' ',LTNAME)
    ELSE CONCAT(FNAME,' ',LTNAME)
    END AS CUST_NAME ,
    A.ACNUMBER
from customer c
join account a
on c.custid=a.custid
where a.ASTATUS='Terminated';



-- Medium Complexity Questions:-

--1st Question:-
select 
Transaction_Type,
count(Transaction_Type) as Trans_Count
from Account a
join Trandetails t
on a.acnumber=t.acnumber
where a.custid='C00001'
group by Transaction_Type;

--2nd Question:-
select
c.custid,
c.fname,
c.city,
b.bcity
from customer c
join account a
on c.custid=a.custid
join branch b
on a.bid=b.bid
where c.city != b.bcity;

-- 3rd Question:-
select
c.custid,
c.fname,
c.ltname
from customer c
join loan l
on c.custid=l.custid
group by c.custid,c.fname,c.ltname
having count(Distinct l.bid)>1;

--4th Question:-
select
count(Distinct l.custid) as Count
from customer c
join loan l
on c.custid=l.custid
left join account a
on l.custid=a.custid
where a.custid is null;

--5th Question:-
SELECT
    a.acnumber AS Account_id,
    a.opening_balance +
    COALESCE(SUM(t.transaction_amount), 0) AS Deposit_Amount
FROM account a
LEFT JOIN trandetails t
    ON a.acnumber = t.acnumber
   AND t.transaction_type = 'Deposit'
GROUP BY
    a.acnumber,
    a.opening_balance;



--6th Question:-
select 
count(*) as Count_Customer
from customer c
left join account a
on c.custid=a.custid
where a.acnumber is null;


-- 7th Question:-
select 
b.bcity,
b.bname,
count(a.acnumber) as account_count
from branch b
left join account a
on a.bid=b.bid
group by b.bcity , b.bname
order by b.bcity, b.bname;


--8th Question:-
select 
c.fname as Customer_firstname
from customer c
join account a
on c.custid=a.custid
group by c.custid,c.fname
having count(a.acnumber)>1;


--9th Question:-
select
c.fname as Customer_firstname
from customer c
join account a
on c.custid=a.custid
group by c.custid,c.fname
having count(distinct a.bid)>=2;


--10th Question:-
select 
c.custid as Customer_Number,
c.fname || ' ' || c.ltname as Customer_Name,
a.acnumber as Account_Number,
count(t.tnumber) as Count_Trans
from customer c
join account a
on c.custid=a.custid
 left join trandetails t
on a.acnumber=t.acnumber
group by c.custid,c.fname,c.ltname,a.acnumber;



-- Complex Questions:-

--1st Question:-
select 
ACNUMBER
from trandetails 
group by acnumber
order by count(tnumber) DESC
limit 1;


--2nd Question:-
select 
b.bname,
b.bcity
from branch b
join account a
on a.bid=b.bid
group by b.bname,b.bcity
order by count(distinct a.custid) desc
limit 1;


--3rd Question:-

SELECT
a.acnumber AS account_number,
a.opening_balance
+ SUM(
    CASE
        WHEN t.transaction_type =         'Deposit' THEN t.transaction_amount
            WHEN t.transaction_type = 'Withdrawal' THEN -t.transaction_amount
            ELSE 0
        END
      ) AS balance_amount
FROM account a
LEFT JOIN trandetails t
ON a.acnumber = t.acnumber
WHERE a.acnumber = 'A00001'
GROUP BY
    a.acnumber,
    a.opening_balance;


--4th Question:-

SELECT
a.acnumber AS account_number,
    SUM(
        CASE 
            WHEN t.transaction_type = 'Deposit' 
            THEN t.transaction_amount 
            ELSE 0 
        END
    ) AS deposit_amount,
    SUM(
        CASE 
            WHEN t.transaction_type = 'Withdrawal' 
            THEN t.transaction_amount 
            ELSE 0 
        END
    ) AS withdrawal_amount
FROM account a
JOIN trandetails t
    ON a.acnumber = t.acnumber
GROUP BY
    a.acnumber
HAVING
    SUM(
        CASE 
            WHEN t.transaction_type = 'Withdrawal' 
            THEN t.transaction_amount 
            ELSE 0 
        END
    )
    >
    SUM(
        CASE 
            WHEN t.transaction_type = 'Deposit' 
            THEN t.transaction_amount 
            ELSE 0 
        END
    );
    

--5th Question:-

SELECT
    c.custid AS customer_number,
    c.fname  AS firstname,
    c.ltname AS lastname
FROM customer c
JOIN loan l
    ON c.custid = l.custid
GROUP BY
    c.custid,
    c.fname,
    c.ltname
HAVING
    COUNT(DISTINCT l.bid) >= 2
    AND
    SUM(l.loan_amount) = (
        SELECT MAX(total_loan)
        FROM (
            SELECT
                SUM(loan_amount) AS total_loan
            FROM loan
            GROUP BY custid
            HAVING COUNT(DISTINCT bid) >= 2
        )
    );
    








