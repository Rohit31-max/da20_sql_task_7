select * from employees

create or replace function salary_level(sal int)
returns varchar as $$
BEGIN
    if sal < 60000 THEN
        return 'Low';
    elseif sal >= 20000 AND sal <= 70000 THEN
        return 'Medium';
    else
        return 'High';
    end if;
END;
$$ language plpgsql;

select * from employees

