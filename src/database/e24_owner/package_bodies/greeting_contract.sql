create or replace package body e24_owner.greeting_contract as

    function render (
        p_text   varchar2,
        p_suffix varchar2 default null
    ) return varchar2 is
    begin
        if trim(p_text) is null
           or length(trim(p_text)) > 100 then
            raise_application_error(-20410, 'Greeting text must contain 1 to 100 characters.');
        end if;

        return 'Hello '
               || trim(p_text)
               || p_suffix;
    end;

    function hello (
        p_name varchar2
    ) return varchar2 is
    begin
        return render(p_text => p_name);
    end;

    function render_v2 (
        p_text varchar2
    ) return varchar2 is
    begin
        return
            json_object(
                'message' value render(p_text)
            returning varchar2);
    end;

end;
/


-- sqlcl_snapshot {"hash":"65a588df4d8742bf7abbb281a1576c9c7c688c9d","type":"PACKAGE_BODY","name":"GREETING_CONTRACT","schemaName":"E24_OWNER","sxml":""}