-- liquibase formatted sql
-- changeset E24_OWNER:1796232373681 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/hello_entries.sql
-- sqlcl_snapshot src/database/e24_owner/tables/hello_entries.sql:null:ae66fe4156f364d3a3fe6750ea427545b94384b8:create

create table ${e24_owner}.hello_entries (
    entry_id   number generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20 noorder nocycle
    nokeep noscale not null enable,
    entry_text varchar2(100 char) not null enable,
    active     char(1 byte) default 'Y' not null enable
);

-- changeset E24_OWNER:1796232373697 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/hello_entries.sql
-- sqlcl_snapshot src/database/e24_owner/tables/hello_entries.sql:null:43622e8bf3fadb1d9096cfd97991f60dc235c5ef:create

alter table ${e24_owner}.hello_entries
    add
        check ( active in ( 'Y', 'N' ) ) enable;

-- changeset E24_OWNER:1796232373714 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/hello_entries.sql
-- sqlcl_snapshot src/database/e24_owner/tables/hello_entries.sql:null:c061dd03bc5a60cf29ba19b1ba68251607e62a09:create

alter table ${e24_owner}.hello_entries
    add constraint hello_text_valid
        check ( length(trim(entry_text)) between 1 and 100 ) enable;

-- changeset E24_OWNER:1796232373720 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/hello_entries.sql
-- sqlcl_snapshot src/database/e24_owner/tables/hello_entries.sql:null:6a8ef53bd3cc8412754050405f2d8e038775674c:create

alter table ${e24_owner}.hello_entries add primary key ( entry_id )
    using index enable;

