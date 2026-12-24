import {chromium} from "playwright-core"
import fs from 'node:fs/promises'
import path from 'node:path'
import {createServer} from 'node:http'
const dir=process.argv[2]
const server=createServer(async(req,res)=>{
 try{
 const file=req.url.slice(1)
 if(!/^[a-z0-9._-]+$/i.test(file))throw Error()
 const contents=await fs.readFile('public/'+file)
 res.setHeader('content-type',file.endsWith('.wasm')?'application/wasm':file.endsWith('.js')?'text/javascript':'text/html')
 res.end(contents)
 }catch{res.writeHead(404).end()}
})
await new Promise(r=>server.listen(0,'127.0.0.1',r))
const b=await chromium.launch({executablePath:process.env.CHROME||'C:/Program Files/Google/Chrome/Application/chrome.exe'})
try{
 const page=await b.newPage()
 await page.goto('http://127.0.0.1:'+server.address().port+'/index.html')
 for(const name of (process.argv.slice(3).length?process.argv.slice(3):['Ray1','Ray2','Fluent','Linoria','WindUI'])){
  let input=await fs.readFile(path.join(dir,name+'.lua'),'utf8')
  if(name==='Ray2')input=input.split('```lua Stable')[1].split('\n').slice(1).join('\n').split('```')[0]
  const x=await page.evaluate(input=>new Promise((resolve,reject)=>{
    const w=new Worker('worker.js',{type:'module'})
    w.onmessage=e=>{w.terminate();resolve(e.data)}
    w.onerror=e=>reject(Error(e.message))
    w.postMessage({input,mode:'Auto'})
  }),input)
  console.log(name,x.error||[x.types,x.count,x.notes.length,x.notes.slice(-2)])
  if(x.error||!x.count||!x.out.includes('Polymorph.luau'))process.exitCode=1
  else await fs.writeFile(path.join(dir,name+'.result'),x.out)
 }
}finally{await b.close();server.close()}
