import {Presentation,PresentationFile} from 'file:///C:/Program%20Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1218-836-0_26.1218.836.0_x64__3k8sg7r9htsxt/dependencies/node/node_modules/@oai/artifact-tool/dist/artifact_tool.mjs';
const p=Presentation.create({slideSize:{width:1280,height:720}});
const C={dark:'#10382D',green:'#147D54',mint:'#E3F3E9',bg:'#F5F8F5',ink:'#17382B',muted:'#496459',white:'#FFFFFF',line:'#C6D9CE',gold:'#F1C875'};
function box(s,x,y,w,h,fill){return s.shapes.add({geometry:'rect',position:{left:x,top:y,width:w,height:h},fill,line:{style:'solid',fill:'none',width:0}})}
function txt(s,t,x,y,w,h,size=24,color=C.ink,bold=false){let a=s.shapes.add({geometry:'textbox',position:{left:x,top:y,width:w,height:h},fill:'none',line:{style:'solid',fill:'none',width:0}});a.text=t;a.text.style={fontFamily:'Aptos',fontSize:size+'px',color,bold};return a}
function slide(title,kicker='PROJECT OVERVIEW'){let s=p.slides.add();s.background.fill=C.bg;box(s,0,0,14,720,C.green);txt(s,kicker,64,36,1000,26,16,C.green,true);txt(s,title,64,76,1150,65,40,C.dark,true);box(s,64,655,1152,2,C.line);txt(s,'MEDIFIND  /  CS-314 MOBILE APPLICATION DEVELOPMENT LAB',64,670,950,26,14,C.muted,true);txt(s,String(p.slides.items.length).padStart(2,'0'),1160,670,56,26,14,C.muted,true);return s}
function panel(s,x,y,w,h,n,title,body){box(s,x,y,w,h,C.white);box(s,x,y,6,h,C.green);txt(s,n,x+22,y+20,w-44,28,18,C.green,true);txt(s,title,x+22,y+57,w-44,50,27,C.dark,true);txt(s,body,x+22,y+112,w-44,h-120,21,C.muted)}
function phone(s,x,y,title,lines){box(s,x,y,238,402,C.dark);box(s,x+8,y+12,222,378,C.white);box(s,x+18,y+26,202,34,C.mint);txt(s,'✚  MediFind',x+24,y+29,190,27,18,C.green,true);txt(s,title,x+20,y+76,200,65,23,C.dark,true);lines.forEach((l,i)=>{box(s,x+20,y+145+i*58,198,49,i===lines.length-1?C.green:C.mint);txt(s,l,x+27,y+153+i*58,185,39,15,i===lines.length-1?C.white:C.ink,true)})}
{
let s=p.slides.add();s.background.fill=C.dark;box(s,64,64,62,8,C.gold);txt(s,'CS-314  /  SEMESTER PROJECT',64,96,700,36,19,C.gold,true);txt(s,'MediFind',64,187,740,105,76,C.white,true);txt(s,'Medicine availability for nearby pharmacies',64,310,685,108,34,C.white);txt(s,'University of Engineering & Technology Peshawar\nDepartment of Computer Science  •  Fifth Semester',64,540,720,80,20,C.mint);phone(s,930,150,'Find medicines',['Medicine name','Search location','Request availability']);
}
{
let s=slide('The problem and our solution');panel(s,64,172,548,410,'01','The problem','People may need to call several pharmacies to check whether a medicine is available.\n\nPharmacy staff need a clear way to see and respond to nearby requests.');panel(s,640,172,576,410,'02','The MediFind approach','A user submits a medicine and search location. Nearby participating pharmacies can receive requests and respond. The app displays the returned results.');
}
{
let s=slide('Two users share one availability workflow');panel(s,64,170,355,410,'01','Medicine seeker','Enter a medicine and location. Submit a request and review the pharmacy results.');panel(s,462,170,355,410,'02','Pharmacy staff','Open the request inbox and mark a request available or unavailable.');panel(s,860,170,356,410,'03','App feedback','Show progress while waiting. Explain empty results and failures with readable messages.');
}
{
let s=slide('Mobile screens follow the main journey','SCREEN DESIGN');phone(s,82,180,'Welcome',['Email','Password','Sign in']);phone(s,378,180,'Find your medicine',['Quick access','Popular searches','Open search']);phone(s,674,180,'Find medicines',['Medicine name','Coordinates','Request availability']);phone(s,970,180,'Nearby results',['Pharmacy details','Contact information','View result']);txt(s,'Illustrative screen layouts based on the project design. Capture the running app for actual screenshots.',82,607,1120,34,17,C.muted);
}
{
let s=slide('The project separates screens and data','IMPLEMENTATION');panel(s,64,174,350,390,'01','Flutter client','Dart screens provide forms, navigation and reusable styling.');panel(s,464,174,350,390,'02','Service layer','The client service handles medicine requests and returns results to the screen.');panel(s,864,174,352,390,'03','Existing backend','Express handles application requests. MongoDB stores project data. Firebase Core is initialized in the mobile app.');
}
{
let s=slide('Pharmacy staff respond from their inbox','FEATURES');phone(s,100,174,'Request inbox',['Nearby requests','Medicine details','Review request']);phone(s,390,174,'Request details',['Medicine name','Available','Unavailable']);txt(s,'What to demonstrate',695,192,485,45,30,C.dark,true);txt(s,'1. Open a pending request.\n\n2. Choose an availability response.\n\n3. Show the resulting feedback when the connected environment is available.',695,256,485,310,23,C.muted);
}
{
let s=slide('Three members contributed to the project','TEAM RESPONSIBILITIES');
let roles=[['Hazrat Bilal','24PWBCS1345','Flutter UI and Firebase integration'],['Haroon Ur Rashid','24PWBCS1357','Medicine search and pharmacy features'],['Khalida Afghan','24PWBCS1416','Testing and documentation']];
roles.forEach(([n,r,d],i)=>{let x=64+i*398;box(s,x,188,365,350,C.white);box(s,x,188,365,8,C.green);txt(s,'0'+(i+1),x+22,216,310,34,18,C.green,true);txt(s,n,x+22,264,326,55,27,C.dark,true);txt(s,r,x+22,322,320,34,20,C.muted);txt(s,d,x+22,391,320,110,23,C.ink,true)});
}
{
let s=slide('Lab milestones shaped the project','LAB 10–15');let rows=[['10','Project scope and Firebase connection'],['11','Screen design and classroom API practice'],['12','Opening screens and navigation'],['13','Complete UI flow and validation'],['14','Connect the core medicine request flow'],['15','Demonstrate the app and explain contributions']];rows.forEach(([n,t],i)=>{let y=157+i*77;box(s,64,y,1152,64,i%2?C.white:C.mint);txt(s,n,86,y+13,75,40,25,C.green,true);txt(s,t,178,y+13,1000,42,25,C.dark,true)});
}
{
let s=slide('A clear demo shows each important state','DEMONSTRATION');panel(s,64,171,548,414,'01','Main flow','Open the app, enter a medicine and location, then request availability. Show results or the empty state. Demonstrate the pharmacy response with a test account when available.');panel(s,640,171,576,414,'02','Feedback and evidence','Show required-field validation and loading feedback. Explain a handled failure. Use actual device captures for evidence. Live results depend on the running backend.');
}
{
let s=slide('MediFind project summary','QUESTIONS');txt(s,'A mobile workflow for requesting medicine availability from nearby pharmacies.',64,204,900,140,42,C.dark,true);box(s,64,390,120,7,C.green);txt(s,'Thank you',64,430,700,70,38,C.green,true);txt(s,'Questions and discussion',64,510,700,45,24,C.muted);
}
await (await PresentationFile.exportPptx(p)).save('MediFind_Final_Demonstration.pptx');
if(process.env.PREVIEW==='1'){
 const fs=await import('node:fs/promises');
 const b=await p.export({format:'webp',montage:true});
 await fs.writeFile('.medifind-preview.webp',new Uint8Array(await b.arrayBuffer()));
}
