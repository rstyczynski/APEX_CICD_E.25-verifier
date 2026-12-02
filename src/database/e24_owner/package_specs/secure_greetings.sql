create or replace package e24_owner.secure_greetings authid definer as
    procedure submit_request (
        p_key     varchar2,
        p_country varchar2,
        p_text    varchar2
    );

end;
/


-- sqlcl_snapshot {"hash":"b5457fc8c15ccce5e2c8a29203f6461ee3e5d74a","type":"PACKAGE_SPEC","name":"SECURE_GREETINGS","schemaName":"E24_OWNER","sxml":""}