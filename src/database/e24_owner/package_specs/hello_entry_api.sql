create or replace package e24_owner.hello_entry_api authid definer as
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


-- sqlcl_snapshot {"hash":"35769f588eb61e10a4c72771dcc6773cb4ee1f0d","type":"PACKAGE_SPEC","name":"HELLO_ENTRY_API","schemaName":"E24_OWNER","sxml":""}