// Minnisbankinn – service worker: appið opnast án nets
const VERSION='mb-2026-12-03-1';
const CORE=['./','./index.html','./manifest.webmanifest','./icon-192.png','./icon-512.png','./apple-touch-icon.png',
 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.120.0/dist/umd/supabase.js'];
self.addEventListener('install',e=>{e.waitUntil(caches.open(VERSION).then(c=>c.addAll(CORE)).then(()=>self.skipWaiting()))});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(ks=>Promise.all(ks.filter(k=>k!==VERSION).map(k=>caches.delete(k)))).then(()=>self.clients.claim()))});
self.addEventListener('fetch',e=>{
 const r=e.request;if(r.method!=='GET')return;
 const u=new URL(r.url);
 if(u.hostname.endsWith('supabase.co'))return; // gögn: alltaf beint á netið
 if(u.origin===location.origin){
  // sama uppruni: svara úr skyndiminni strax, uppfæra í bakgrunni
  e.respondWith(caches.open(VERSION).then(async c=>{
   const key=r.mode==='navigate'?'./index.html':r;
   const hit=await c.match(key,{ignoreSearch:r.mode==='navigate'});
   const net=fetch(r).then(res=>{if(res.ok)c.put(key,res.clone());return res}).catch(()=>hit);
   return hit||net}));
  return}
 if(/(^|\.)(jsdelivr\.net|googleapis\.com|gstatic\.com)$/.test(u.hostname)){
  e.respondWith(caches.open(VERSION).then(async c=>{const hit=await c.match(r);if(hit)return hit;
   const res=await fetch(r);if(res.ok||res.type==='opaque')c.put(r,res.clone());return res}))}
});
