-- liquibase formatted sql
-- changeset E24_OWNER:1796232373667 stripComments:false  logicalFilePath:e24-qualification/e24_owner/package_bodies/greeting_contract.sql
-- sqlcl_snapshot src/database/e24_owner/package_bodies/greeting_contract.sql:null:7853215032c5418fffc42002e9bb290d3bc91ca6:create

create or replace package body ${e24_owner}.greeting_contract as

    function render (
        p_text   varchar2,
        p_suffix varchar2 default null
    ) return varchar2 is
    begin
        if trim(p_text) is null
           or length(trim(p_text)) > 100 then
            raise_application_error(-20410, 'Greeting text must contain 1 to 100 characters.');
        end if;

        return 'Hello '
               || trim(p_text)
               || p_suffix;
    end;

    function hello (
        p_name varchar2
    ) return varchar2 is
    begin
        return render(p_text => p_name);
    end;

    function render_v2 (
        p_text varchar2
    ) return varchar2 is
    begin
        return
            json_object(
                'message' value render(p_text)
            returning varchar2);
    end;

end;
/

