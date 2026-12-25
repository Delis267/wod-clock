/* Glue-Code: verbindet die Sätze aus den .feature-Dateien in tests/features mit der App.
   Jeder Schritt bekommt die „Welt“ eines Szenarios (w) und die Werte aus den Platzhaltern.
   Platzhalter: {int} Zahl, {string} Text in "Anführungszeichen", {zeit} m:ss
   Gegliedert wie die App: Einstellen, laufende Uhr, Ergebnis, Gespeichert. */
import {step,eq,ok} from './lib/gherkin.js';

/* ---------- Welt: eine frisch geladene App pro Szenario ---------- */
const DEF={mode:'tabata',prep:10,sound:false,theme:'system',
  cfg:{tabata:{work:20,rest:10,rounds:8,sets:1,setRest:60},amrap:{dur:720,sets:1,setRest:60},emom:{every:60,rounds:10},fortime:{cap:1200,rounds:0}}};
const clone=o=>JSON.parse(JSON.stringify(o));
const sec=z=>{const [m,s]=z.split(':');return +m*60+ +s};
const list=s=>s.split(/,\s*|\s+und\s+/).filter(Boolean);
const rows=table=>table.slice(1).map(r=>r.join(' | ')).join('\n');

export class World{
  constructor(){this.s=clone(DEF);this.store={};this.frame=null}
  /* Einstellungen gehen nur vor dem Laden der App (sie liegen in localStorage) */
  set(fn){ok(!this.frame,'Einstellungen müssen vor dem Start der App stehen (als „Angenommen“ vor dem ersten „Wenn“)');fn(this.s)}
  async app(){
    if(this.frame)return;
    localStorage.clear();localStorage.setItem('wodclock.s',JSON.stringify(this.s));
    for(const [k,v] of Object.entries(this.store))localStorage.setItem('wodclock.'+k,JSON.stringify(v));
    const f=document.createElement('iframe');f.className='app';
    await new Promise(r=>{f.onload=r;f.src='/index.html?fakeclock';document.body.append(f)});
    this.frame=f;this.bind()}
  /* App neu laden wie nach dem Schließen und Öffnen: localStorage bleibt */
  async reload(){await this.app();
    await new Promise(r=>{this.frame.onload=r;this.win.location.reload()});this.bind()}
  bind(){this.win=this.frame.contentWindow;this.doc=this.win.document;this.clock=this.win.__clock}
  $(s){return this.doc.querySelector(s)}
  $$(s){return [...this.doc.querySelectorAll(s)]}
  visible(el){return !!el&&el.getClientRects().length>0&&this.win.getComputedStyle(el).visibility!=='hidden'}
  /* sichtbarer Text der Seite, so wie er im Quelltext steht (ohne CSS-Großschreibung) */
  visibleText(){const out=[],tw=this.doc.createTreeWalker(this.doc.body,NodeFilter.SHOW_TEXT);
    while(tw.nextNode()){const p=tw.currentNode.parentElement;if(p&&this.visible(p))out.push(tw.currentNode.textContent)}
    return out.join(' ').replace(/\s+/g,' ')}
  label(b){return b.getAttribute('aria-label')||b.textContent.trim()}
  button(label,root=this.doc){
    const b=[...root.querySelectorAll('button')].filter(b=>this.visible(b)).find(b=>b.textContent.trim()===label||b.getAttribute('aria-label')===label);
    ok(b,`Kein sichtbarer Knopf „${label}“`);return b}
  tapClock(){const c=this.$('#clock'),P=this.win.PointerEvent;
    c.dispatchEvent(new P('pointerdown',{bubbles:true}));c.dispatchEvent(new P('pointerup',{bubbles:true}));c.click()}
  state(){return this.$('#run').dataset.state}
  /* sichtbarer Screen, benannt wie in der App */
  screen(){
    if(this.$('#run').classList.contains('show'))return this.$('#fin').classList.contains('show')?'Ergebnis':'Laufende Uhr';
    if(this.visible(this.$('#vSaved')))return 'Gespeichert';
    if(this.visible(this.$('#vSetup')))return 'Timer einstellen';
    return '(keiner)'}
  /* Zeilen der Rundenliste unter der Uhr als "Runde | Zeit | Gesamt" */
  laps(){return this.$$('#rInfo [data-lap]').map(r=>['runde','zeit','gesamt'].map(k=>r.querySelector('[data-col="'+k+'"]').textContent.trim()).join(' | '))}
  after(){if(this.win&&this.win.__errors.length)throw new Error('JavaScript-Fehler in der App: '+this.win.__errors.join(' | '))}
  dispose(){if(this.frame)this.frame.remove()}
}

/* =====================================================================================================
   Voraussetzungen (Angenommen …): liegen vor dem Öffnen der App fest, wie bei jemandem, der sie schon benutzt hat
   ===================================================================================================== */
step('der Countdown ist {int} Sekunden',(w,n)=>w.set(s=>{s.prep=n}));
/* Abkürzung für die Specs: Das Workout startet ohne Countdown. In der App wählbar sind 3, 5, 10 oder 30 Sekunden. */
step('der Countdown ist aus',w=>w.set(s=>{s.prep=0}));
step('die Töne sind an',w=>w.set(s=>{s.sound=true}));
step('die Töne sind aus',w=>w.set(s=>{s.sound=false}));
step('Tabata ist eingestellt auf {int} Sekunden Work, {int} Sekunden Rest und {int} Runden',
  (w,work,rest,rounds)=>w.set(s=>Object.assign(s.cfg.tabata,{work,rest,rounds})));
step('Tabata hat {int} Sätze mit {int} Sekunden Rest dazwischen',(w,sets,setRest)=>w.set(s=>Object.assign(s.cfg.tabata,{sets,setRest})));
step(['AMRAP dauert {int} Minuten','AMRAP dauert {int} Minute'],(w,n)=>w.set(s=>{s.cfg.amrap.dur=n*60}));
step('Tabata nimmt den Rest nach der letzten Runde mit',w=>w.set(s=>{s.cfg.tabata.lastRest=true}));
step('AMRAP hat {int} Sätze mit {int} Sekunden Rest dazwischen',(w,sets,setRest)=>w.set(s=>Object.assign(s.cfg.amrap,{sets,setRest})));
step('EMOM hat {int} Runden zu je {int} Sekunden',(w,rounds,every)=>w.set(s=>Object.assign(s.cfg.emom,{rounds,every})));
step('For Time hat kein Cap und kein Rundenziel',w=>w.set(s=>Object.assign(s.cfg.fortime,{cap:0,rounds:0})));
step('For Time hat {int} Runden als Ziel und {int} Minuten Cap',(w,rounds,cap)=>w.set(s=>Object.assign(s.cfg.fortime,{cap:cap*60,rounds})));
step(['For Time hat kein Rundenziel und {int} Minuten Cap','For Time hat kein Rundenziel und {int} Minute Cap'],(w,cap)=>w.set(s=>Object.assign(s.cfg.fortime,{cap:cap*60,rounds:0})));
step('For Time hat {int} Runden als Ziel und kein Cap',(w,rounds)=>w.set(s=>Object.assign(s.cfg.fortime,{cap:0,rounds})));
/* gespeicherte Listen: EMOM 5, EMOM 6, … (Verlauf und Ergebnisse) bzw. AMRAP 5, AMRAP 6, … (Favoriten) */
step('der Verlauf enthält {int} Workouts',(w,n)=>{w.set(()=>{});w.store.hist=Array.from({length:n},(_,i)=>({mode:'emom',cfg:{every:60,rounds:5+i}}))});
step('die Ergebnisliste enthält {int} Workouts',(w,n)=>{w.set(()=>{});
  w.store.results=Array.from({length:n},(_,i)=>({mode:'emom',cfg:{every:60,rounds:5+i},at:Date.now()-(i+1)*864e5,res:[],work:300+60*i}))});
/* gespeichert vor dem Schalter „Rest nach der letzten Runde“: ohne das Feld lastRest */
step('ein klassisches Tabata steht aus einer älteren Version im Verlauf und bei den Favoriten',w=>{w.set(()=>{});
  const e={mode:'tabata',cfg:{work:20,rest:10,rounds:8,sets:1,setRest:60}};w.store.hist=[e];w.store.fav=[e]});
step('es gibt {int} Favoriten',(w,n)=>{w.set(()=>{});w.store.fav=Array.from({length:n},(_,i)=>({mode:'amrap',cfg:{dur:300+60*i,sets:1,setRest:60}}))});
step('ich habe schon {int} Workouts geschafft',(w,n)=>{w.set(()=>{});w.store.count=n});

/* =====================================================================================================
   Allgemeine Aktionen und Screens
   ===================================================================================================== */
step('ich die App öffne',w=>w.app());
step('ich die App neu lade',w=>w.reload());
step('ich auf {string} tippe',async(w,label)=>{await w.app();w.button(label).click();
  /* Rundenzeiten zählen ab dem Start (siehe „ich tippe Runden bei …“) */
  if(label==='Start'||label==='Nochmal')w.startAt=w.clock.now()});
step(['sehe ich den Screen {string}','ich sehe den Screen {string}'],(w,name)=>eq(w.screen(),name,'Sichtbarer Screen'));
step(['sehe ich {string}','ich sehe {string}'],(w,t)=>ok(w.visibleText().includes(t),`„${t}“ ist nicht zu sehen`));
step(['steht nirgends {string}','nirgends steht {string}'],(w,t)=>ok(!w.visibleText().includes(t),`„${t}“ ist zu sehen`));

/* =====================================================================================================
   Timer einstellen
   ===================================================================================================== */
const modeBtn=(w,mode)=>{const b=w.$$('#modes button').find(b=>b.textContent===mode);ok(b,`Kein Workout-Typ „${mode}“`);return b};
step('ich den Modus {string} wähle',async(w,mode)=>{await w.app();modeBtn(w,mode).click()});
step('ich {string} starte',async(w,mode)=>{await w.app();modeBtn(w,mode).click();w.$('#start').click();w.startAt=w.clock.now()});
step(['kann ich diese Workout-Typen wählen: {string}','ich kann diese Workout-Typen wählen: {string}'],(w,l)=>eq(w.$$('#modes button').map(b=>b.textContent).join(', '),l,'Workout-Typen'));
step(['ist der Workout-Typ {string} gewählt','der Workout-Typ {string} ist gewählt'],(w,mode)=>
  eq(w.$$('#modes [aria-pressed="true"]').map(b=>b.textContent).join(', '),mode,'Gewählter Workout-Typ'));

/* Countdown vor dem Start */
step('ich den Countdown auf {int} Sekunden stelle',async(w,n)=>{
  await w.app();const b=w.$(`#vSetup [data-prep="${n}"]`);ok(b&&w.visible(b),`Keine Countdown-Wahl „${n} s“`);b.click()});
step(['kann ich beim Countdown {string} wählen','beim Countdown kann ich {string} wählen'],(w,l)=>
  eq(w.$$('#vSetup [data-prep]').filter(b=>w.visible(b)).map(b=>b.textContent).join(', '),l,'Countdown-Wahl'));
step(['ist beim Countdown {int} Sekunden gewählt','beim Countdown sind {int} Sekunden gewählt'],(w,n)=>{
  const on=w.$$('#vSetup [data-prep][aria-pressed="true"]').map(b=>b.dataset.prep);eq(on.join(','),String(n),'Gewählter Countdown')});

/* Einstellungen (Screen „Timer einstellen“ oder „Gespeichert“): data-setting/data-value an jeder Zeile,
   data-quick-for an jeder Schnellwahl. Die Liste enthält alles, was man einstellen kann, in der Reihenfolge der App. */
const settingsRoot=w=>w.screen()==='Gespeichert'?w.$('#prefs'):w.$('#body');
const setting=(w,name)=>{const e=[...settingsRoot(w).querySelectorAll(`[data-setting="${name}"]`)].find(x=>w.visible(x));ok(e,`Keine Einstellung „${name}“`);return e};
const quick=(w,name)=>{const e=w.$(`#body [data-quick-for="${name}"]`);ok(e&&w.visible(e),`Keine Schnellwahl für „${name}“`);return e};
step(['gibt es diese Einstellungen:','es gibt diese Einstellungen:'],(w,table)=>{
  const got=[...settingsRoot(w).querySelectorAll('[data-setting],[data-quick-for]')].filter(e=>w.visible(e)).map(e=>e.dataset.setting
    ?`${e.dataset.setting} | ${e.dataset.value}`
    :`Schnellwahl ${e.dataset.quickFor} | ${[...e.querySelectorAll('button')].map(b=>b.textContent).join(', ')}`);
  eq(got.join('\n'),rows(table),'Einstellungen')});
step(['zeigt die Einstellung {string} {string}','die Einstellung {string} zeigt {string}',
  'zeigt das Feld {string} {zeit}','das Feld {string} zeigt {zeit}','zeigt das Feld {string} {string}','das Feld {string} zeigt {string}'],
  (w,name,v)=>eq(setting(w,name).dataset.value,v,`Einstellung „${name}“`));
const tapIn=(w,name,label)=>{const root=w.$$(`[data-setting="${name}"],[data-section="${name}"]`).find(x=>w.visible(x));
  ok(root,`Keine Einstellung und kein Bereich „${name}“`);w.button(label.replace(/^-$/,'−'),root).click()};
step('ich {string} einschalte',(w,name)=>{const b=setting(w,name).querySelector('[role="switch"]');ok(b,`„${name}“ ist kein Schalter`);b.click()});
step(['gibt es keine Einstellung {string}','es gibt keine Einstellung {string}'],(w,name)=>
  ok(![...settingsRoot(w).querySelectorAll(`[data-setting="${name}"]`)].some(x=>w.visible(x)),`Die Einstellung „${name}“ ist zu sehen`));
step('ich bei {string} auf {string} tippe',(w,name,label)=>tapIn(w,name,label));
step('ich bei {string} {int}-mal auf {string} tippe',(w,name,n,label)=>{for(let i=0;i<n;i++)tapIn(w,name,label)});
step('ich bei {string} die Schnellwahl {string} wähle',(w,name,v)=>w.button(v,quick(w,name)).click());
step(['ist bei {string} die Schnellwahl {string} gewählt','bei {string} ist die Schnellwahl {string} gewählt'],(w,name,v)=>
  eq([...quick(w,name).querySelectorAll('[aria-pressed="true"]')].map(b=>b.textContent).join(', '),v,`Gewählte Schnellwahl für „${name}“`));
/* Scrollrad: Minuten und Sekunden (5-Sekunden-Schritte) einstellen */
function wheelTo(w,name,z){
  const e=setting(w,name);ok(e.dataset.pick,`„${name}“ hat kein Scrollrad`);e.click();w.clock.tick(32);
  const [wm,ws]=w.$$('#wheels .wheel'),s=sec(z);ok(wm&&ws,'Das Scrollrad ist nicht offen');
  wm.scrollTop=Math.floor(s/60)*44;ws.scrollTop=(s%60)/5*44}
step('ich {string} im Scrollrad auf {zeit} stelle',(w,name,z)=>{wheelTo(w,name,z);w.$('#shOk').click()});
step('ich {string} im Scrollrad auf {zeit} drehe und abbreche',(w,name,z)=>{wheelTo(w,name,z);w.$('#shNo').click()});
/* Übersicht unter den Einstellungen (Ablauf mit Gesamtzeit bzw. Runden mit Tempo) */
const overview=w=>[...w.$$('#body [data-overview]')].find(e=>w.visible(e));
step(['zeigt die Übersicht {string}','die Übersicht zeigt {string}'],(w,t)=>{const o=overview(w);ok(o,'Keine Übersicht zu sehen');
  eq([...o.firstElementChild.children].map(x=>x.textContent.trim()).join(' · '),t,'Übersicht')});
step(['gibt es keine Übersicht','es gibt keine Übersicht'],w=>ok(!overview(w),'Es ist eine Übersicht zu sehen'));

/* =====================================================================================================
   Laufende Uhr
   ===================================================================================================== */
step('ich auf die Uhr tippe',w=>w.tapClock());
step('ich {int}-mal auf die Uhr tippe',(w,n)=>{for(let i=0;i<n;i++)w.tapClock()});
step('ich die Uhr lange drücke',w=>{const c=w.$('#clock'),P=w.win.PointerEvent;
  c.dispatchEvent(new P('pointerdown',{bubbles:true}));w.clock.tick(600);c.dispatchEvent(new P('pointerup',{bubbles:true}));c.click()});
step(['{int} Sekunden vergehen','{int} Sekunde vergeht'],(w,n)=>w.clock.tick(n*1000));
/* Zeitpunkte zählen ab Beginn von Work, also nach dem Countdown */
step(/^ich tippe Runden bei (.+)$/,(w,l)=>{
  const workStart=w.startAt+w.s.prep*1000;
  for(const z of list(l)){const t=workStart+sec(z)*1000;
    ok(t>=w.clock.now(),`${z} liegt in der Vergangenheit`);w.clock.tick(t-w.clock.now());w.tapClock()}});
step('ich auf das × von Runde {int} tippe',(w,n)=>{const b=w.$(`#rInfo [data-del="${n-1}"]`);ok(b,`Kein × bei Runde ${n}`);b.click()});

step(['ist die Uhr pausiert','die Uhr ist pausiert'],w=>eq(w.state(),'paused','Zustand der Uhr'));
step(['läuft die Uhr','die Uhr läuft'],w=>eq(w.state(),'running','Zustand der Uhr'));
/* Alles, was die Uhr anzeigt, als Tabelle: Phase, Zeit, Runde(n), von/Ziel (falls da) und die Zeile unten.
   Die Namen der Zeilen sind die Beschriftungen in der Uhr, leere Anzeigen stehen als „–“. */
function clockRows(w){
  const r=[['Phase',w.$('#lT').textContent],['Zeit',w.$('#ledT').getAttribute('aria-label')],[w.$('#lR').textContent,w.$('#ledR').getAttribute('aria-label')]];
  if(w.visible(w.$('#cG')))r.push([w.$('#lG').textContent,w.$('#ledG').getAttribute('aria-label')]);
  r.push(['Unten',w.$('#footR').textContent]);
  return r.map(([k,v])=>`${k} | ${v||'–'}`).join('\n')}
step(['zeigt die Uhr:','die Uhr zeigt:'],(w,table)=>eq(clockRows(w),rows(table),'Anzeige der Uhr'));
step(['zeigt die Uhr {string}','die Uhr zeigt {string}'],(w,t)=>eq(w.$('#lT').textContent,t,'Phasenanzeige'));
step(['zeigt die Uhr keine Phase','die Uhr zeigt keine Phase'],w=>eq(w.$('#lT').textContent,'','Phasenanzeige'));
step(['zeigt die Uhr die Zeit {zeit}','die Uhr zeigt die Zeit {zeit}'],(w,z)=>eq(w.$('#ledT').getAttribute('aria-label'),z,'Zeit'));
step(['zeigt der Rundenzähler {int}','der Rundenzähler zeigt {int}'],(w,n)=>eq(w.$('#ledR').getAttribute('aria-label'),String(n),'Rundenzähler'));
step(['lautet der Titel {string}','der Titel lautet {string}'],(w,t)=>eq(w.$('#rTitle').textContent,t,'Titel'));
step(['lautet der Hinweis {string}','der Hinweis lautet {string}'],(w,t)=>{const h=w.$('[data-hint]');eq(h&&h.textContent.trim(),t,'Hinweis')});
/* Knöpfe der laufenden Uhr (die Uhr selbst und die × der Rundenliste zählen nicht);
   die Knöpfe unter der Uhr nur, wenn sie bedienbar sind (aria-hidden) */
function runButtons(w){
  const top=[w.$('#rClose'),w.$('#rSnd')].filter(b=>w.visible(b));
  const c=w.$('#rCtl'),ctl=c.getAttribute('aria-hidden')==='true'?[]:[...c.querySelectorAll('button')].filter(b=>w.visible(b));
  return [...top,...ctl].map(b=>w.label(b)).join(', ')}
step(['gibt es in der laufenden Uhr die Knöpfe {string}','in der laufenden Uhr gibt es die Knöpfe {string}'],(w,l)=>
  eq(runButtons(w),l,'Knöpfe der laufenden Uhr'));
step(['steht auf dem Knopf {string}','auf dem Knopf steht {string}'],(w,t)=>{const b=w.$('#rCtl button');eq(b&&b.textContent.trim(),t,'Knopf unter der Uhr')});

/* ---------- Töne ---------- */
/* Die App meldet jeden gespielten Ton an window.__snd (nur im Test vorhanden, siehe tests/lib/clock.js).
   Gehört wird im Test nichts; geprüft wird, welcher Ton in welcher Reihenfolge ausgelöst wurde. */
const SOUND={count:null,work:'Work',rest:'Rest',lap:'Runde',end:'Ende'};
step(['waren diese Töne zu hören: {string}','diese Töne waren zu hören: {string}'],(w,l)=>{
  let n=0;const heard=w.win.__snd.map(([name])=>{if(name!=='count')return SOUND[name]||name;return String(3-(n++%3))});
  eq(heard.join(', '),l,'Töne')});

/* ---------- Ablauf-Leiste in der Uhr ---------- */
/* data-*-Haken: #rProg trägt data-elapsed/data-total (Sekunden) bzw. data-done (Runden), die Abschnitte data-block */
const fmtZ=s=>`${Math.floor(s/60)}:${String(Math.round(s%60)).padStart(2,'0')}`;
const KIND={work:'Work',rest:'Rest',setrest:'Rest'};
const prog=w=>{const p=w.$('#rProg');ok(p&&w.visible(p)&&p.querySelector('[data-block]'),'Keine Ablauf-Leiste zu sehen');return p};
step(['zeigt die Ablauf-Leiste die Abschnitte {string}','die Ablauf-Leiste zeigt die Abschnitte {string}'],(w,l)=>
  eq([...prog(w).querySelectorAll('[data-block]')].map(b=>`${KIND[b.dataset.kind]} ${fmtZ(+b.dataset.dur)}`).join(', '),l,'Abschnitte der Ablauf-Leiste'));
step(['hat die Ablauf-Leiste {int} Abschnitte','die Ablauf-Leiste hat {int} Abschnitte'],(w,n)=>eq(prog(w).querySelectorAll('[data-block]').length,n,'Abschnitte der Ablauf-Leiste'));
step(['steht die Ablauf-Leiste bei {zeit} von {zeit}','die Ablauf-Leiste steht bei {zeit} von {zeit}'],(w,a,b)=>{const p=prog(w);
  eq(`${fmtZ(+p.dataset.elapsed)} von ${fmtZ(+p.dataset.total)}`,`${a} von ${b}`,'Stand der Ablauf-Leiste')});
step(/^(?:zeigt die Ablauf-Leiste Rundenstriche bei|die Ablauf-Leiste zeigt Rundenstriche bei) (.+)$/,(w,l)=>
  eq([...prog(w).querySelectorAll('[data-tick]')].map(t=>fmtZ(+t.dataset.tick)).join(', '),list(l).join(', '),'Rundenstriche'));
step(['sind in der Ablauf-Leiste {int} Runden erledigt','in der Ablauf-Leiste sind {int} Runden erledigt'],(w,n)=>eq(prog(w).dataset.done,String(n),'Erledigte Runden in der Ablauf-Leiste'));
step(['gibt es keine Ablauf-Leiste','es gibt keine Ablauf-Leiste'],w=>{const p=w.$('#rProg');ok(!p||!w.visible(p)||!p.querySelector('[data-block]'),'Es ist eine Ablauf-Leiste zu sehen')});

/* ---------- Rundenliste unter der Uhr ---------- */
step(['ist Runde {int} zum Löschen markiert','Runde {int} ist zum Löschen markiert'],(w,n)=>{
  const r=w.$('#rInfo [data-armed]');ok(r,'Keine Runde ist markiert');
  eq(r.dataset.lap,String(n),'Markierte Runde');eq(r.querySelector('[data-col="zeit"]').textContent,'Löschen?','Text der markierten Zeile')});
step(['ist keine Runde zum Löschen markiert','keine Runde ist zum Löschen markiert'],w=>ok(!w.$('#rInfo [data-armed]'),'Eine Runde ist noch markiert'));
step(['lautet die Rundenliste:','die Rundenliste lautet:'],(w,table)=>eq(w.laps().join('\n'),rows(table),'Rundenliste'));
step(['gibt es keine Rundenliste','es gibt keine Rundenliste'],w=>eq(w.laps().length,0,'Zeilen der Rundenliste'));
step(['ist in der Rundenliste Runde {int} als schnellste markiert','in der Rundenliste ist Runde {int} als schnellste markiert'],(w,n)=>
  eq(w.$$('#rInfo [data-best]').map(r=>r.dataset.lap).join(', '),String(n),'Schnellste Runde'));

/* =====================================================================================================
   Ergebnis
   ===================================================================================================== */
const finShown=w=>w.screen()==='Ergebnis';
step(['erscheint das Ergebnis {string}','das Ergebnis {string} erscheint'],(w,t)=>{
  eq(w.state(),'done','Zustand der Uhr');ok(finShown(w),'Der Ergebnis-Screen ist nicht zu sehen');eq(w.$('#fT').textContent,t,'Ergebnis-Titel')});
step(['erscheint das Ergebnis {string} für {string}','das Ergebnis {string} für {string} erscheint'],(w,t,name)=>{
  eq(w.state(),'done','Zustand der Uhr');ok(finShown(w),'Der Ergebnis-Screen ist nicht zu sehen');
  eq(`${w.$('#fT').textContent} für ${w.$('#fS').textContent}`,`${t} für ${name}`,'Ergebnis')});
step(['ist kein Ergebnis zu sehen','es ist kein Ergebnis zu sehen'],w=>ok(!finShown(w),'Der Ergebnis-Screen ist zu sehen'));
/* alle Zeilen des Ergebnisses (data-result/data-value), in der Reihenfolge der App */
step(['zeigt das Ergebnis:','das Ergebnis zeigt:'],(w,table)=>
  eq(w.$$('#fR [data-result]').map(d=>`${d.dataset.result} | ${d.dataset.value}`).join('\n'),rows(table),'Ergebnis'));
step(['gibt es im Ergebnis die Knöpfe {string}','im Ergebnis gibt es die Knöpfe {string}'],(w,l)=>
  eq(w.$$('#fin button').filter(b=>w.visible(b)).map(b=>w.label(b)).join(', '),l,'Knöpfe im Ergebnis'));

/* Rundenzeiten (Ergebnis-Screen und Ergebnisliste); die Spalten kommen aus der Kopfzeile der Tabelle, „Satz“ aus der umgebenden Gruppe */
const lapRows=(w,sel)=>w.$$(sel+' [data-lap]').filter(r=>w.visible(r));
function lapTable(w,sel,table,what){
  const cols=table[0].map(c=>c.toLowerCase());
  const got=lapRows(w,sel).map(r=>cols.map(k=>k==='satz'?r.closest('[data-set]').dataset.set:r.querySelector('[data-col="'+k+'"]').textContent.trim()).join(' | '));
  eq(got.join('\n'),rows(table),what)}
step(['lautet die Rundenliste im Ergebnis:','die Rundenliste im Ergebnis lautet:'],(w,table)=>lapTable(w,'#fSp',table,'Rundenliste im Ergebnis'));
step(['gibt es im Ergebnis keine Rundenliste','im Ergebnis gibt es keine Rundenliste'],w=>ok(!lapRows(w,'#fSp').length,'Im Ergebnis steht eine Rundenliste'));
step(['ist im Ergebnis Runde {int} als schnellste markiert','im Ergebnis ist Runde {int} als schnellste markiert'],(w,n)=>
  eq(w.$$('#fSp [data-best]').map(r=>r.dataset.lap).join(', '),String(n),'Schnellste Runde im Ergebnis'));

/* =====================================================================================================
   Gespeichert
   ===================================================================================================== */
step(['zeigt „Gespeichert“ die Bereiche {string}','„Gespeichert“ zeigt die Bereiche {string}'],(w,l)=>
  eq(w.$$('#vSaved [data-section]').filter(e=>w.visible(e)).map(e=>e.dataset.section).join(', '),l,'Bereiche unter „Gespeichert“'));

/* Ergebnisliste */
const results=w=>w.$$('#resList [data-entry]');
step(['hat die Ergebnisliste {int} Einträge','hat die Ergebnisliste {int} Eintrag','die Ergebnisliste hat {int} Einträge'],(w,n)=>eq(results(w).length,n,'Einträge in der Ergebnisliste'));
step(['ist das oberste Ergebnis {string} mit {string}','das oberste Ergebnis ist {string} mit {string}'],(w,name,sum)=>{
  const e=results(w)[0];ok(e,'Die Ergebnisliste ist leer');
  eq(e.querySelector('[data-name]').textContent,name,'Name des obersten Ergebnisses');
  eq(e.querySelector('[data-summary]').textContent,sum,'Ergebnis des obersten Eintrags')});
step('ich das oberste Ergebnis aufklappe',w=>{const e=results(w)[0];ok(e,'Die Ergebnisliste ist leer');
  const b=e.querySelector('[aria-expanded]');ok(b,'Das oberste Ergebnis lässt sich nicht aufklappen');b.click()});
step(['lauten die Rundenzeiten des obersten Ergebnisses:','die Rundenzeiten des obersten Ergebnisses lauten:'],(w,table)=>
  lapTable(w,'#resList [data-entry]:first-child',table,'Rundenzeiten des obersten Ergebnisses'));
step(['sind keine Rundenzeiten aufgeklappt','es sind keine Rundenzeiten aufgeklappt'],w=>ok(!lapRows(w,'#resList').length,'In der Ergebnisliste sind Rundenzeiten aufgeklappt'));

/* Favoriten und Verlauf: Einträge heißen wie in der App (CrossFit-Kurzschreibweise, z. B. „EMOM 6“) */
const LISTS={Verlauf:'#histList',Favoriten:'#favList'};
const listEl=(w,name)=>{const e=w.$(LISTS[name]);ok(e,`Keine Liste „${name}“`);return e};
const names=(w,name)=>[...listEl(w,name).querySelectorAll('[data-name]')].map(e=>e.textContent);
const entry=(w,name,t)=>{const e=[...listEl(w,name).querySelectorAll('[data-name]')].find(x=>x.textContent===t);
  ok(e,`„${t}“ steht nicht in der Liste „${name}“`);return e.closest('[data-load]').parentElement};
step(['lautet der Verlauf {string}','der Verlauf lautet {string}'],(w,l)=>eq(names(w,'Verlauf').join(', '),l,'Verlauf'));
step(['lauten die Favoriten {string}','die Favoriten lauten {string}'],(w,l)=>eq(names(w,'Favoriten').join(', '),l,'Favoriten'));
step(['ist der Verlauf leer','der Verlauf ist leer'],w=>eq(names(w,'Verlauf').join(', '),'','Verlauf'));
step(['gibt es keine Favoriten','es gibt keine Favoriten'],w=>eq(names(w,'Favoriten').join(', '),'','Favoriten'));
step(['steht {string} ganz oben im Verlauf','{string} steht ganz oben im Verlauf'],(w,t)=>eq(names(w,'Verlauf')[0],t,'Erster Verlaufseintrag'));
step(/^ich (?:im Verlauf|bei den Favoriten) auf "([^"]*)" tippe$/,(w,t)=>{
  const where=w.$$('#histList [data-name]').some(e=>e.textContent===t)?'Verlauf':'Favoriten';entry(w,where,t).querySelector('[data-load]').click()});
step(/^ich (im Verlauf|bei den Favoriten) bei "([^"]*)" auf den Stern tippe$/,(w,where,t)=>
  entry(w,where==='im Verlauf'?'Verlauf':'Favoriten',t).querySelector('[data-star]').click());
step(['ist {string} im Verlauf als Favorit markiert','{string} ist im Verlauf als Favorit markiert'],(w,t)=>
  eq(entry(w,'Verlauf',t).querySelector('[data-star]').getAttribute('aria-pressed'),'true',`Stern bei „${t}“`));
step(['ist {string} im Verlauf nicht als Favorit markiert','{string} ist im Verlauf nicht als Favorit markiert'],(w,t)=>
  eq(entry(w,'Verlauf',t).querySelector('[data-star]').getAttribute('aria-pressed'),'false',`Stern bei „${t}“`));
step(['steht bei {string} der Knopf {string}','bei {string} steht der Knopf {string}'],(w,name,label)=>{
  const sec=w.$(`[data-section="${name}"]`);ok(sec,`Kein Bereich „${name}“`);w.button(label,sec)});
step(['ist die Liste {string} vollständig sichtbar','die Liste {string} ist vollständig sichtbar'],(w,name)=>{
  const e=listEl(w,name);ok(e.clientHeight>=e.scrollHeight,`${name}: nur ${e.clientHeight} px von ${e.scrollHeight} px sichtbar`)});
step(['lässt sich die Seite scrollen','die Seite lässt sich scrollen'],w=>{
  const e=w.$$('[data-scroll]').find(x=>w.visible(x));ok(e,'Kein sichtbarer Scrollbereich');ok(e.scrollHeight>e.clientHeight,`Kein Scrollen möglich (${e.scrollHeight} px Inhalt, ${e.clientHeight} px Platz)`)});

/* Darstellung: Hell und Dunkel erzwingen das Farbschema, Auto folgt dem System */
const THEME={hell:'light',dunkel:'dark','wie das System':null};
step(/^(?:erscheint die App|die App erscheint) (hell|dunkel|wie das System)$/,(w,t)=>
  eq(w.doc.documentElement.getAttribute('data-theme'),THEME[t],'Farbschema der App'));
