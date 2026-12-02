-- liquibase formatted sql
-- changeset E24_OWNER:1796232373685 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/greeting_audit.sql
-- sqlcl_snapshot src/database/e24_owner/tables/greeting_audit.sql:null:b25df67ea1c78a4988a511078bfee4e82f4d39c9:create

create table ${e24_owner}.greeting_audit (
    country_code varchar2(2 byte) not null enable,
    request_key  varchar2(80 byte) not null enable,
    actor        varchar2(255 byte) not null enable
);

-- changeset E24_OWNER:1796232373693 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/greeting_audit.sql
-- sqlcl_snapshot src/database/e24_owner/tables/greeting_audit.sql:null:e3c0153574c3dee82199f03a03ebd9e1035ad24f:create

alter table ${e24_owner}.greeting_audit
    add primary key ( country_code,
                      request_key )
        using index enable;

