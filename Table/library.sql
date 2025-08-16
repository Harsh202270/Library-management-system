drop user library cascade
/
create user library identified by library
/
grant dba to library
/
conn library/library
/
create table student
(
 stud_ID nvarchar2(10) constraint studentidpkchk primary key,
 stfname nvarchar2(10) not null,
 stlname nvarchar2(10) not null,
 stcourse nvarchar2(120) not null,
 styear nvarchar2(10) not null,
 stcontact nvarchar2(12) not null,
 stage nvarchar2(10) not null,
 stbirthdate nvarchar2(10) not null,
 stgender nvarchar2(10) not null
);
create table book
(
 book_ID nvarchar2(10) constraint bookidpkchk primary key,
 bktitle nvarchar2(10) not null,
 bkedition nvarchar2(10) not null,
 bkauthor nvarchar2(120) not null,
 bkpublisher nvarchar2(10) not null,
 bkcopies nvarchar2(12) not null,
 bk_source nvarchar2(10) not null,
 bk_cost nvarchar2(10) not null,
 bk_remarks nvarchar2(10) not null
);
create table users
(
 staff_ID nvarchar2(10)  constraint usersidpkchk primary key,
 stffname nvarchar2(10) not null,
 stflname nvarchar2(10) not null,
 stfcontactnumber nvarchar2(120) not null,
 stfemail nvarchar2(10) not null,
 stfaddress nvarchar2(12) not null,
 stfpassword nvarchar2(10) not null,
 stftype nvarchar2(10) not null
);
create table Borrowers_Records
(
 Borrowers_ID nvarchar2(10) constraint borrowers_recordsidpkchk primary key,
 book_ID nvarchar2(10) constraint bookidpkchk1 references book(book_id) on delete cascade not null,
 bktitle nvarchar2(10) not null,
 stud_ID nvarchar2(120) constraint studentidpkchk1 references student(stud_id) on delete cascade not null, 
 stfname nvarchar2(10) not null,
 stflname nvarchar2(12) not null,
 staff_ID nvarchar2(10) constraint usersidpkchk1 references users(staff_id) on delete cascade not null,
 studentNOcopies nvarchar2(10) not null,
 releaseDate nvarchar2(10) not null,
 dueDate nvarchar2(10) not null
);
Create table login
(
	id nvarchar2(10) constraint loginidpkchk primary key,
	pwd nvarchar2(10) not null
);
create table Book_Return_Records
(
 Borrowers_ID nvarchar2(10) constraint book_return_recordsidpkchk2 references borrowers_records(borrowers_id) on delete cascade,
 book_ID nvarchar2(10) constraint bookidpkchk2 references book(book_id) on delete cascade not null,
 bktitle nvarchar2(10) not null,
 stud_ID nvarchar2(120) constraint studentidpkchk2 references student(stud_id) on delete cascade not null,
 stfname nvarchar2(10) not null,
 stflname nvarchar2(12) not null,
 staff_ID nvarchar2(10) constraint usersidpkchk2 references users(staff_id) on delete cascade not null,
 studentNOcopies nvarchar2(10) not null,
 releaseDate nvarchar2(10) not null,
 dueDate nvarchar2(10) not null,
 bkdatereturn nvarchar2(10) not null
);

insert into login values('library','library');
commit;