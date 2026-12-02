-- liquibase formatted sql
-- changeset E24_OWNER:1796232373654 stripComments:false  logicalFilePath:e24-qualification/e24_owner/package_specs/secure_greetings.sql
-- sqlcl_snapshot src/database/e24_owner/package_specs/secure_greetings.sql:null:47d5f7f78bcc7c24e44937dd7800a18f80bb8b9e:create

create or replace package ${e24_owner}.secure_greetings authid definer as
    procedure submit_request (
        p_key     varchar2,
        p_country varchar2,
        p_text    varchar2
    );

end;
/

