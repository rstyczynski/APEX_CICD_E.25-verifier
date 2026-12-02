const {test}=require('node:test'),assert=require('node:assert/strict');
const {qualifiedContext}=require('../lib/prepared.cjs');
const legacy={method:'SQLcl PROJECT packaged migrations',build:'25.4.1.022.0618'};
const current={method:legacy.method,build:'26.3.2.330.1443',workspace:'E24_TARGET_APP',application:812103,pdb:'FREEPDB1'};
test('qualified historical context remains unchanged',()=>assert.deepEqual(qualifiedContext(legacy),{workspace:'E21_APP',pdb:'FREEPDB1',application:812103}));
for(const pdb of ['FREEPDB1','E24CLIPDB'])test('qualified E24 context '+pdb,()=>assert.deepEqual(qualifiedContext({...current,pdb}),{workspace:current.workspace,pdb,application:812103}));
for(const [field,value]of [['method','fixture install'],['build','26.3.0'],['workspace','OTHER'],['application',812104],['pdb','OTHER']])test('refuse unqualified E24 '+field,()=>assert.throws(()=>qualifiedContext({...current,[field]:value}),/Unqualified native preparation/));
test('native prepared policy refuses missing preparation before any database setup',async()=>{
 const prior=process.env.APXTEST_PREPARED_JSON;delete process.env.APXTEST_PREPARED_JSON;
 try{await assert.rejects(require('../lib/oracle.cjs').runNative({policy:{preparation:'SQLcl PROJECT packaged migrations'}},{suites:[]},'/not-used'),/Native PROJECT preparation is required/);}
 finally{if(prior===undefined)delete process.env.APXTEST_PREPARED_JSON;else process.env.APXTEST_PREPARED_JSON=prior;}
});
