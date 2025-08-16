25-05-2023**********************************************************

create or replace trigger stugender before insert on student for each row 
declare 
begin 
	if(lower(:new.stgender) not in ('male','female')) then 
	   raise_application_error (-20000,'Gender should be male or female');
	end if;
	if(:new.stud_id not like 'S___') then 
		raise_application_error (-20001,'Id must starts with S___');
	end if;
end;
/
