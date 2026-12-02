-- liquibase formatted sql
-- changeset E24_OWNER:1796232373659 stripComments:false  logicalFilePath:e24-qualification/e24_owner/ref_constraints/greeting_audit.e24_owner.greeting_requests.sql
-- sqlcl_snapshot src/database/e24_owner/ref_constraints/greeting_audit.e24_owner.greeting_requests.sql:null:472439be6f30cd6db62c1fbbfd0430d4192b8f1b:create

alter table ${e24_owner}.greeting_audit
    add
        foreign key ( country_code,
                      request_key )
            references ${e24_owner}.greeting_requests ( country_code,
                                                        request_key )
        enable;

