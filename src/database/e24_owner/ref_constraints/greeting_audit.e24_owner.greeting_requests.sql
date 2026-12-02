alter table e24_owner.greeting_audit
    add
        foreign key ( country_code,
                      request_key )
            references e24_owner.greeting_requests ( country_code,
                                                     request_key )
        enable;


-- sqlcl_snapshot {"hash":"f545366ed9249955c81aa8777229049f9e06dc82","type":"REF_CONSTRAINT","name":"GREETING_AUDIT.E24_OWNER.GREETING_REQUESTS","schemaName":"E24_OWNER","sxml":""}