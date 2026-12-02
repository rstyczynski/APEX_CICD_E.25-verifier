-- liquibase formatted sql
-- changeset E24_OWNER:1796232373618 stripComments:false  logicalFilePath:e24-qualification/e24_owner/package_specs/greeting_contract.sql
-- sqlcl_snapshot src/database/e24_owner/package_specs/greeting_contract.sql:null:51d66e343540aaa087a6fc22fd12d52df2577009:create

create or replace package ${e24_owner}.greeting_contract authid definer as
    function render (
        p_text   varchar2,
        p_suffix varchar2 default null
    ) return varchar2;
 -- Deprecated in 1.1; callable for all 1.x consumers, removal requires 2.0.
    function hello (
        p_name varchar2
    ) return varchar2;

    function render_v2 (
        p_text varchar2
    ) return varchar2;

end;
/

