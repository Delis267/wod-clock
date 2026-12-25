/* Vergleicht zwei Screenshots ohne Abhängigkeiten: PNG lesen (nur Node/zlib) und in 4×4-Blöcken vergleichen.
   Chrome rendert die Leuchteffekte der LED-Ziffern nicht immer pixelgleich; das sind einzelne verstreute Pixel.
   Gemittelt über einen Block fallen sie kaum ins Gewicht, eine echte Änderung wie ein anderer Text oder eine andere
   Ziffer schon. */
const fs=require('fs'),zlib=require('zlib');

/* liest PNGs mit 8 Bit je Kanal, RGB oder RGBA, ohne Interlacing (so speichert Chrome Screenshots) */
function readPNG(file){
  const b=fs.readFileSync(file);let p=8,w,h,ct,idat=[];
  while(p<b.length){const len=b.readUInt32BE(p),type=b.toString('ascii',p+4,p+8),d=b.subarray(p+8,p+8+len);
    if(type==='IHDR'){w=d.readUInt32BE(0);h=d.readUInt32BE(4);ct=d[9];if(d[8]!==8||d[12]!==0||(ct!==2&&ct!==6))throw new Error(file+': PNG-Format nicht unterstützt')}
    else if(type==='IDAT')idat.push(d);else if(type==='IEND')break;p+=12+len}
  const bpp=ct===6?4:3,stride=w*bpp,raw=zlib.inflateSync(Buffer.concat(idat)),px=Buffer.alloc(h*stride);
  for(let y=0;y<h;y++){const f=raw[y*(stride+1)],src=y*(stride+1)+1,o=y*stride;
    for(let x=0;x<stride;x++){const a=x>=bpp?px[o+x-bpp]:0,up=y?px[o-stride+x]:0,ul=y&&x>=bpp?px[o-stride+x-bpp]:0;let v=raw[src+x];
      if(f===1)v+=a;else if(f===2)v+=up;else if(f===3)v+=(a+up)>>1;
      else if(f===4){const q=a+up-ul,pa=Math.abs(q-a),pb=Math.abs(q-up),pc=Math.abs(q-ul);v+=pa<=pb&&pa<=pc?a:pb<=pc?up:ul}
      px[o+x]=v&255}}
  return {w,h,bpp,px}}

/* true, wenn sich die Bilder sichtbar unterscheiden: andere Größe oder die mittlere Abweichung in einem 4×4-Block
   liegt über LIMIT. Gemittelt wird der Betrag je Pixel, damit sich hellere und dunklere Pixel nicht aufheben. */
function differs(fileA,fileB,N=4,LIMIT=24){
  const A=readPNG(fileA),B=readPNG(fileB);if(A.w!==B.w||A.h!==B.h)return true;
  for(let by=0;by+N<=A.h;by+=N)for(let bx=0;bx+N<=A.w;bx+=N)for(let c=0;c<3;c++){let s=0;
    for(let y=by;y<by+N;y++)for(let x=bx;x<bx+N;x++)s+=Math.abs(A.px[(y*A.w+x)*A.bpp+c]-B.px[(y*B.w+x)*B.bpp+c]);
    if(s/(N*N)>LIMIT)return true}
  return false}

module.exports={readPNG,differs};
