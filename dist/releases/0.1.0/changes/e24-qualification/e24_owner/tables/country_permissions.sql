-- liquibase formatted sql
-- changeset E24_OWNER:1796232373676 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/country_permissions.sql
-- sqlcl_snapshot src/database/e24_owner/tables/country_permissions.sql:null:784b9b8582d50be7eb55cec04accbc099ff49112:create

create table ${e24_owner}.country_permissions (
    user_name    varchar2(255 byte) not null enable,
    country_code varchar2(2 byte) not null enable,
    enabled      char(1 byte) default 'Y' not null enable
);

-- changeset E24_OWNER:1796232373701 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/country_permissions.sql
-- sqlcl_snapshot src/database/e24_owner/tables/country_permissions.sql:null:deea0d8210a5a597edbee35fc34e4272e41c3795:create

alter table ${e24_owner}.country_permissions
    add
        check ( country_code in ( 'PL', 'DE' ) ) enable;

-- changeset E24_OWNER:1796232373708 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/country_permissions.sql
-- sqlcl_snapshot src/database/e24_owner/tables/country_permissions.sql:null:f7732adcb03f18503a8303d6a6c1978c9524a410:create

alter table ${e24_owner}.country_permissions
    add
        check ( enabled in ( 'Y', 'N' ) ) enable;

-- changeset E24_OWNER:1796232373717 stripComments:false  logicalFilePath:e24-qualification/e24_owner/tables/country_permissions.sql
-- sqlcl_snapshot src/database/e24_owner/tables/country_permissions.sql:null:3c7c6a3a5b3863a43483c0983e10eb8463ceb940:create

alter table ${e24_owner}.country_permissions
    add primary key ( user_name,
                      country_code )
        using index enable;

