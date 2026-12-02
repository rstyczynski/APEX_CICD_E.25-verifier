-- liquibase formatted sql
-- changeset E24_OWNER:1796232373672 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/greeting_requests.sql
-- sqlcl_snapshot src/database/e24_owner/tables/greeting_requests.sql:null:5bd3aa1e19d90d1f8ab86f6288f901a3bb9bf7c0:create

create table ${e24_owner}.greeting_requests (
    country_code  varchar2(2 byte) not null enable,
    request_key   varchar2(80 byte) not null enable,
    greeting_text varchar2(200 byte) not null enable,
    actor         varchar2(255 byte) not null enable
);

-- changeset E24_OWNER:1796232373705 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/greeting_requests.sql
-- sqlcl_snapshot src/database/e24_owner/tables/greeting_requests.sql:null:4f13b42d3b17c5f41a80098bcfb832c7f8088089:create

alter table ${e24_owner}.greeting_requests
    add primary key ( country_code,
                      request_key )
        using index enable;

