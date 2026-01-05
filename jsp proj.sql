create database userdb;
use userdb;


create table userlogin(
userid int,
username varchar(30),
userpassword varchar(30)

)
delete from userlogin;
insert into userlogin values(101, 'ponkumar', 'kumar@12345');
insert into userlogin values(102, 'ram', 'ram@3322');
insert into userlogin values(103, 'kumar', 'kumar@1122');
insert into userlogin values(104, 'ramkumar', 'ramkumar@2244');
insert into userlogin values(105, 'rajan', 'rajan@007');

create table AdminTable(

AdminID int primary key,
AdminUserName Varchar(40),
AdminPassword Varchar(40)

);

insert into AdminTable values(100, 'admin', 'admin@123');
insert into AdminTable values(200, 'ponkumar', 'kumar123');

select * from AdminTable;

select * from userlogin;
select username, userpassword from userlogin where userid = 102;

update userlogin set userpassword = '112233', username = 'aabb' where userid = 101;
delete from userlogin;


SET SQL_SAFE_UPDATES = 0;

SET SQL_SAFE_UPDATES = 1;