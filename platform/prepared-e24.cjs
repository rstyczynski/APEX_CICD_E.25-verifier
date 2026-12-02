'use strict';
// One source-reference/capture/manifest operation per visible native workflow step.
const fs=require('node:fs'),path=require('node:path'),db=require('oracledb');
const core=require('../lib/core.cjs'),{productionDigest,definitions}=require('../lib/definitions.cjs');
const mode=process.argv[2],root=process.env.APXTEST_ROOT,record=JSON.parse(fs.readFileSync(process.env.E24_PRIVATE_FILE)),out=process.env.E24_RESULT_DIR;
function context(){const ctx=core.context(root),sel=core.selection(ctx,{all:true});if(sel.dirty.length)throw Error('Candidate source is dirty');return {ctx,sel};}
function appFiles(dir,prefix=''){
 const result=[];for(const name of fs.readdirSync(path.join(dir,prefix)).sort()){
  const rel=prefix?prefix+'/'+name:name,p=path.join(dir,rel),s=fs.lstatSync(p);if(s.isSymbolicLink())throw Error('Source/capture symlink refused');
  if(s.isDirectory())result.push(...appFiles(dir,rel));else if(s.isFile())result.push({path:rel,sha256:core.hash(fs.readFileSync(p))});else throw Error('Nonregular application input');
 }return result;
}
async function main(){
 fs.mkdirSync(out,{recursive:true});const {ctx,sel}=context();
 if(mode==='baseline'){
  const conn=await db.getConnection(record.source);try{const definition=await definitions(conn),sha256=await productionDigest(conn);fs.writeFileSync(path.join(out,'source-baseline.json'),JSON.stringify({method:'independent committed-source authoring before native deployment',source:sel.candidate,inputs:sel.inputs,sha256,definition,construction:'Separate E24_OWNER schema materialized by visible SQLcl calls to committed native source, before target deployment'},null,2)+'\n',{flag:'wx'});}finally{await conn.close();}
 }else if(mode==='apex-match'){
  const expected=appFiles(path.join(root,'src/database/e24_owner/apex_apps/e24-qualify'));
  const actual=appFiles(path.join(process.env.E24_CAPTURE,'src/database/e24_target/apex_apps/e24-qualify'));
  if(!core.equal(expected,actual)){
   const e=new Map(expected.map(x=>[x.path,x.sha256])),a=new Map(actual.map(x=>[x.path,x.sha256]));
   fs.writeFileSync(path.join(out,'apex-mismatch.json'),JSON.stringify({missing:expected.filter(x=>!a.has(x.path)).map(x=>x.path),added:actual.filter(x=>!e.has(x.path)).map(x=>x.path),changed:actual.filter(x=>e.has(x.path)&&e.get(x.path)!==x.sha256).map(x=>x.path)},null,2)+'\n');throw Error('Actual native APEX capture differs from committed candidate');
  }
  fs.writeFileSync(path.join(out,'apex-match.json'),JSON.stringify({source:sel.candidate,allNativeFilesMatch:true,files:actual},null,2)+'\n');
 }else if(mode==='manifest'){
  const baseline=core.read(path.join(out,'source-baseline.json')),apex=core.read(path.join(out,'apex-match.json'));
  if(baseline.source!==sel.candidate||apex.source!==sel.candidate||!apex.allNativeFilesMatch||!core.equal(baseline.inputs,core.committedSnapshot(ctx,['e5','e6'],sel.candidate)))throw Error('Independent source/capture baseline mismatch');
  const version=fs.readFileSync(process.env.E24_SQLCL_VERSION,'utf8').trim();if(version!=='SQLcl: Release 26.3.2.0 Production Build: 26.3.2.330.1443')throw Error('Actual qualified SQLcl release/build mismatch');
  const suites={};for(const suite of ['e5','e6'])suites[suite]={schema:record.target.user,password:record.target.password,connect:record.target.connectString,expectedDefinition:baseline.sha256,archiveSha256:core.hash(fs.readFileSync(process.env.E24_ARCHIVE))};
  const value={source:sel.candidate,method:'SQLcl PROJECT packaged migrations',build:'26.3.2.330.1443',workspace:record.workspace,pdb:record.pdb,application:record.application,framework:'UT3',phase:record.phase,nativeProjectCommit:process.env.E24_NATIVE_COMMIT,baseline:{method:baseline.method,source:baseline.source,sha256:core.hash(fs.readFileSync(path.join(out,'source-baseline.json'))),apexSha256:core.hash(fs.readFileSync(path.join(out,'apex-match.json')))},suites};
  fs.writeFileSync(process.env.APXTEST_PREPARED_JSON,JSON.stringify(value),{mode:0o600});
 }else throw Error('Unknown source-reference operation');
 console.log('PASS E24 native prepared '+mode+'; candidate '+sel.candidate);
}
main().catch(e=>{let text=e.message;for(const k of ['source','target'])if(record[k]?.password)text=text.replaceAll(record[k].password,'[REDACTED]');console.error(text);process.exitCode=1;});
