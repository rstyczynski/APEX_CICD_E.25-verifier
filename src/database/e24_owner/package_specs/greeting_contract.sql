create or replace package e24_owner.greeting_contract authid definer as
    function render (
        p_text   varchar2,
        p_suffix varchar2 default null
    ) return varchar2;
 -- Deprecated in 1.1; callable for all 1.x consumers, removal requires 2.0.
    function hello (
        p_name varchar2
    ) return varchar2;

    function render_v2 (
        p_text varchar2
    ) return varchar2;

end;
/


-- sqlcl_snapshot {"hash":"3c192c156970fbc2b51644b299e276d268449ab2","type":"PACKAGE_SPEC","name":"GREETING_CONTRACT","schemaName":"E24_OWNER","sxml":""}