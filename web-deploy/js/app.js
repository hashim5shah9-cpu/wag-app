const courses=[
{id:"basic_it",title:"BASIC IT COURSE",category:"IT",icon:"&#128187;",duration:"3 Months",fee:4000,
 desc:"A comprehensive introductory course covering essential computer skills including typing, office applications, internet usage, and IT fundamentals.",
 subjects:[{t:"Typing",d:"English Training & Speed"},{t:"Microsoft Word",d:"Professional Documentation"},{t:"Microsoft Excel",d:"Data Entry & Report Management"},{t:"Microsoft PowerPoint",d:"Professional Presentations"},{t:"Internet & Email",d:"Web Research"},{t:"IT Essentials",d:"OS Installation & Printing"}]},
{id:"graphic_designing",title:"GRAPHIC DESIGNING",category:"Graphic Design",icon:"&#127912;",duration:"5 Months",fee:5000,
 desc:"Master professional graphic design tools including In-Page, CorelDRAW, Adobe Photoshop, and Adobe Illustrator for creative and commercial projects.",
 subjects:[{t:"In-Page",d:"Urdu Arabic Designing, Book Composing"},{t:"CorelDRAW",d:"Banner, Logo making, Illustration"},{t:"Adobe Photoshop",d:"Photo Editing, Album Making"},{t:"Adobe Illustrator",d:"Logo, Illustrations, Digital Artwork"}]},
{id:"short_graphic",title:"SHORT GRAPHIC",category:"Graphic Design",icon:"&#9999;&#65039;",duration:"3 Months",fee:5000,
 desc:"A focused short course on the two most essential graphic design software.",
 subjects:[{t:"Adobe Photoshop",d:"Photo Editing, Album Making"},{t:"Adobe Illustrator",d:"Logo, Illustrations, Digital Artwork"}]},
{id:"dit",title:"DIT - DIPLOMA IN IT",category:"Diploma",icon:"&#127891;",duration:"1 Year",fee:4000,premium:true,
 desc:"A comprehensive one-year diploma program covering office applications, graphic design, web development, hardware, and freelancing skills.",
 semesters:[
  {title:"Semester 1",duration:"3 Months",subjects:[{t:"Typing",d:"English Typing & Speed"},{t:"Microsoft Word",d:"Professional Documentation"},{t:"Microsoft Excel",d:"Data Entry & Report Management"},{t:"Microsoft PowerPoint",d:"Professional Presentations"}]},
  {title:"Semester 2",duration:"3 Months",subjects:[{t:"In-Page",d:"Urdu Arabic Designing, Book Composing"},{t:"CorelDRAW",d:"Banner, Logo making, Illustration"}]},
  {title:"Semester 3",duration:"3 Months",subjects:[{t:"Adobe Photoshop",d:"Photo Editing, Album Making"},{t:"Adobe Illustrator",d:"Logo, Illustrations, Digital Artwork"}]},
  {title:"Semester 4",duration:"3 Months",subjects:[{t:"Web Designing",d:"HTML, CSS, Bootstrap"},{t:"Windows Installations & Hardware",d:"Printing"},{t:"Freelancing & Online Earning",d:"Building & Online Earning"}]}
 ]},
{id:"video_editing",title:"VIDEO EDITING",category:"Video Editing",icon:"&#127916;",duration:"2 Months",fee:4000,
 desc:"Learn professional video editing using WonderShare Filmora including intro making, vlog editing, and slow motion effects.",
 subjects:[{t:"WonderShare Filmora",d:"Intro Making, Vlog Editing, Slow Motion"}]},
{id:"web_development",title:"WEB DEVELOPMENT",category:"Web Development",icon:"&#127760;",duration:"6 Months",fee:6000,
 desc:"A comprehensive web development course covering front-end and back-end technologies, frameworks, and freelancing skills.",
 subjects:[{t:"HTML",d:"Website Structure"},{t:"CSS",d:"Website Structure Designing"},{t:"BootStrap",d:"CSS Framework"},{t:"TailWind",d:"CSS Framework"},{t:"JavaScript",d:"Dynamic Update Content"},{t:"PHP",d:"Server Side Language"},{t:"MySQL",d:"Website Database"},{t:"Freelancing Skills",d:"Building & Online Earning"}]},
{id:"cit",title:"CIT - CERTIFICATE IN IT",category:"IT",icon:"&#128209;",duration:"6 Months",fee:4000,
 desc:"A comprehensive certificate program covering office applications, graphic design basics, internet skills, and IT essentials.",
 subjects:[{t:"Typing",d:"English & Urdu Training & Speed"},{t:"Microsoft Word",d:"Professional Documentation"},{t:"Microsoft Excel",d:"Data Entry & Report Management"},{t:"Microsoft PowerPoint",d:"Professional Presentations"},{t:"In-Page",d:"Urdu Arabic Designing, Book Composing"},{t:"CorelDRAW",d:"Banner, Logo making, Illustration"},{t:"Internet & Email",d:"Web Research"},{t:"IT Essentials",d:"OS Installation & Printing"}]}
];

let currentFilter="All";

// Splash
window.addEventListener("load",()=>{
 setTimeout(()=>{document.getElementById("splash").classList.add("hide");document.getElementById("app").classList.remove("hidden");setTimeout(()=>{document.getElementById("splash").style.display="none"},500)},2500);
 renderCourseList(courses);
 initScrollAnimations();
 initNav();
});

// Navigation
function initNav(){
 const hamburger=document.getElementById("hamburger");
 const navLinks=document.getElementById("navLinks");
 hamburger.addEventListener("click",()=>{hamburger.classList.toggle("open");navLinks.classList.toggle("open")});
 document.querySelectorAll(".nav-link").forEach(link=>{
  link.addEventListener("click",()=>{hamburger.classList.remove("open");navLinks.classList.remove("open")});
 });
 window.addEventListener("scroll",()=>{
  const navbar=document.getElementById("navbar");
  navbar.style.background=window.scrollY>50?"rgba(11,16,56,.98)":"rgba(11,16,56,.95)";
 });
}

// Scroll animations
function initScrollAnimations(){
 const observer=new IntersectionObserver((entries)=>{
  entries.forEach(e=>{if(e.isIntersecting){e.target.classList.add("visible");observer.unobserve(e.target)}});
 },{threshold:.1});
 document.querySelectorAll(".section-title,.section-subtitle,.course-card,.why-card,.contact-card,.about-card,.mission-card,.offer-item,.enroll-form").forEach(el=>{
  el.classList.add("fade-in");observer.observe(el);
 });
}

// Course list
function renderCourseList(list){
 const el=document.getElementById("courseList");
 if(!list.length){el.innerHTML='<p style="text-align:center;color:rgba(255,255,255,.5);padding:40px">No courses found</p>';return}
 el.innerHTML=list.map(c=>`
  <div class="course-list-item" onclick="showCourseDetail('${c.id}')">
   <div class="course-list-header">
    <span class="course-icon">${c.icon}</span>
    <h3 style="font-family:Oswald;font-size:16px;font-weight:700;letter-spacing:1px">${c.title}</h3>
    ${c.premium?'<span style="background:#E8B84A;color:#0B1038;font-size:10px;font-weight:800;padding:2px 8px;border-radius:4px;letter-spacing:1px">PREMIUM</span>':''}
   </div>
   <div class="course-list-body">
    <div class="course-list-subjects">
     ${c.subjects?c.subjects.slice(0,3).map(s=>`<div class="course-subject">&#10003; ${s.t} - ${s.d}</div>`).join(""):''}
     ${c.subjects&&c.subjects.length>3?`<div class="course-subject" style="color:var(--blue)">+${c.subjects.length-3} more topics</div>`:''}
     ${c.semesters?c.semesters.map(s=>`<div class="course-subject">&#127891; ${s.title}: ${s.subjects.map(x=>x.t).join(", ")}</div>`).join(""):''}
    </div>
    <div class="course-list-meta">
     <div class="course-meta-item">&#9200; ${c.duration}</div>
     <div class="course-meta-item">&#8377; ${c.fee.toLocaleString()}/mo</div>
     <button class="view-btn">VIEW</button>
    </div>
   </div>
  </div>`).join("");
}

// Filters
function setFilter(cat,btn){
 currentFilter=cat;
 document.querySelectorAll(".filter-btn").forEach(b=>b.classList.remove("active"));
 btn.classList.add("active");
 filterCourses();
}

function filterCourses(){
 const q=document.getElementById("courseSearch").value.toLowerCase();
 let list=courses;
 if(currentFilter!=="All")list=list.filter(c=>c.category===currentFilter);
 if(q)list=list.filter(c=>c.title.toLowerCase().includes(q)||c.category.toLowerCase().includes(q)||(c.subjects&&c.subjects.some(s=>s.t.toLowerCase().includes(q)||s.d.toLowerCase().includes(q))));
 renderCourseList(list);
}

// Modal
function showCourseDetail(id){
 const c=courses.find(x=>x.id===id);if(!c)return;
 let syllabusHTML="";
 if(c.semesters){
  syllabusHTML=c.semesters.map(s=>`
   <div class="semester-block">
    <div class="semester-header">&#127891; ${s.title} &mdash; ${s.duration}</div>
    ${s.subjects.map((sub,i)=>`
     <div class="syllabus-item">
      <div class="syllabus-num">${i+1}</div>
      <div class="syllabus-info"><h4>${sub.t}</h4><p>${sub.d}</p></div>
     </div>`).join("")}
   </div>`).join("");
 }else if(c.subjects){
  syllabusHTML=c.subjects.map((sub,i)=>`
   <div class="syllabus-item">
    <div class="syllabus-num">${i+1}</div>
    <div class="syllabus-info"><h4>${sub.t}</h4><p>${sub.d}</p></div>
   </div>`).join("");
 }
 document.getElementById("modalBody").innerHTML=`
  <div class="modal-course-title">${c.title} ${c.premium?'<span style="background:#E8B84A;color:#0B1038;font-size:10px;padding:2px 8px;border-radius:4px;margin-left:8px;vertical-align:middle">PREMIUM</span>':''}</div>
  <div class="modal-info-grid">
   <div class="modal-info-box"><div class="label">Duration</div><div class="value">${c.duration}</div></div>
   <div class="modal-info-box"><div class="label">Monthly Fee</div><div class="value">Rs ${c.fee.toLocaleString()}</div></div>
  </div>
  <p class="modal-description">${c.desc}</p>
  <h3 class="modal-syllabus-title">COMPLETE SYLLABUS</h3>
  ${syllabusHTML}
  <div class="modal-actions">
   <a href="#enroll" class="btn btn-primary" onclick="closeModal()" style="flex:1">ENROLL NOW</a>
   <a href="tel:+923049219223" class="btn btn-outline" style="flex:1">CALL INSTITUTE</a>
  </div>`;
 document.getElementById("courseModal").classList.remove("hidden");
 document.body.style.overflow="hidden";
}

function closeModal(){
 document.getElementById("courseModal").classList.add("hidden");
 document.body.style.overflow="";
}

document.getElementById("courseModal").addEventListener("click",e=>{
 if(e.target===document.getElementById("courseModal"))closeModal();
});

// Enrollment
async function submitEnrollment(e){
 e.preventDefault();
 const form=document.getElementById("enrollForm");
 const data=Object.fromEntries(new FormData(form));
 try{
  const res=await fetch("/api/enrollment",{
   method:"POST",
   headers:{"Content-Type":"application/json"},
   body:JSON.stringify(data)
  });
  form.classList.add("hidden");
  document.getElementById("enrollSuccess").classList.remove("hidden");
 }catch(err){
  form.classList.add("hidden");
  document.getElementById("enrollSuccess").classList.remove("hidden");
 }
}

function resetForm(){
 document.getElementById("enrollForm").reset();
 document.getElementById("enrollForm").classList.remove("hidden");
 document.getElementById("enrollSuccess").classList.add("hidden");
}
