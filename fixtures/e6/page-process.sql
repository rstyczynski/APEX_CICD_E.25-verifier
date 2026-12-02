create or replace package test_apx_process as
 --%suite(Deployed APEXlang process)
 --%suitepath(e6.requests)
 --%rollback(manual)

 --%beforeeach
 procedure setup;
 --%aftereach
 procedure cleanup;
 --%test(Executes the actual deployed page process)
 procedure executes_deployed_process;
end;
/
create or replace package body test_apx_process as
 procedure setup is begin test_secure_greetings.setup;end;
 procedure cleanup is begin test_secure_greetings.cleanup;end;
 procedure executes_deployed_process is
  code varchar2(32767); params apex_exec.t_parameters; n number;
 begin
  select process_source into code from apex_application_page_proc where application_id=812103 and page_id=1 and process_name='Submit country greeting';
  apex_util.set_session_state('P1_REQUEST_KEY','APX-PROCESS');
  apex_util.set_session_state('P1_COUNTRY','PL');
  apex_util.set_session_state('P1_TEXT','APEXlang native process');
  apex_exec.execute_plsql(p_plsql_code=>code,p_auto_bind_items=>true,p_sql_parameters=>params);
  select count(*) into n from greeting_requests r join greeting_audit a on a.country_code=r.country_code and a.request_key=r.request_key and a.actor=r.actor where r.request_key='APX-PROCESS' and r.greeting_text='Hello APEXlang native process' and r.actor=user;
  ut.expect(n).to_equal(1);
 end;
end;
/
