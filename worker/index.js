export default{async fetch(req,env){
 const u=new URL(req.url),h={'access-control-allow-origin':'*','access-control-allow-headers':'content-type','content-type':'application/json'};
 if(req.method==='OPTIONS')return new Response(null,{headers:h});
 if(u.pathname==='/scores'){const r=await env.DB.prepare('SELECT id,name,score FROM scores ORDER BY score DESC LIMIT 10').all();return new Response(JSON.stringify(r.results),{headers:h})}
 if(u.pathname==='/score'&&req.method==='POST'){let b;try{b=await req.json()}catch(e){b={}}
  const s=Math.floor(+b.score),id=String(b.id||'').slice(0,40),n=String(b.name||'Player').slice(0,12);
  if(!id||!(s>=1&&s<=500))return new Response('{"error":"bad"}',{status:400,headers:h});
  await env.DB.prepare('INSERT INTO scores(id,name,score,at) VALUES(?1,?2,?3,?4) ON CONFLICT(id) DO UPDATE SET name=?2,score=MAX(score,?3),at=?4').bind(id,n,s,Date.now()).run();
  return new Response('{"ok":1}',{headers:h})}
 return new Response('{"error":"not found"}',{status:404,headers:h})}}
