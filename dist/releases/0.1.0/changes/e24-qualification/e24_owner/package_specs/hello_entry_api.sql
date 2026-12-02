-- liquibase formatted sql
-- changeset E24_OWNER:1796232373690 stripComments:false  logicalFilePath:e24-qualification/e24_owner/package_specs/hello_entry_api.sql
-- sqlcl_snapshot src/database/e24_owner/package_specs/hello_entry_api.sql:null:ec1ac2117cc73d3341cae9940be30486145facee:create

create or replace package ${e24_owner}.hello_entry_api authid definer as
    function validation_error (
        p_text varchar2
    ) return varchar2;

    procedure create_entry (
        p_text   varchar2,
        p_active varchar2 default 'Y',
        p_id     out number
    );

end hello_entry_api;
/

