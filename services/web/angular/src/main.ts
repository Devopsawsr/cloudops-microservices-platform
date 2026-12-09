import { Component } from '@angular/core';
import { bootstrapApplication } from '@angular/platform-browser';
@Component({
 selector: 'cloudops-root',
 standalone: true,
 template: `
 <header><a href="/angular/" class="brand"><img src="/logos/brand-logo.jpg" alt="">Cloud and DevOps</a><nav><a href="/login.html">Login</a><a href="/signup.html">Sign up</a><a href="/cart.html">Cart</a></nav></header>
 <main><section class="hero"><div><small>LEARN • BUILD • SHIP</small><h1>Build the skills to run real cloud systems.</h1><p>Practical eBooks, guided learning paths and hands-on DevOps challenges.</p><a class="button" href="/courses.html">Explore courses</a> <a href="/index.html">Original home page</a></div><img src="/covers/hero.jpg" alt="Cloud engineering learning"></section>
 <h2>Explore your learning platform</h2><section class="cards">@for (page of pages; track page.url) {<a class="card" [href]="page.url"><h3>{{page.title}}</h3><p>{{page.description}}</p></a>}</section><p class="note">Angular migration preview. Existing pages and API workflows remain available in the original frontend.</p></main>`
})
class App {
 readonly pages = [
 {title:'Books',url:'/books.html',description:'Explore technical eBooks'},
 {title:'Courses',url:'/courses.html',description:'Build practical skills'},
 {title:'Learning paths',url:'/paths.html',description:'Plan your learning journey'},
 {title:'Dashboard',url:'/dashboard.html',description:'View your progress'},
 {title:'My learning',url:'/learning.html',description:'Continue learning'},
 {title:'Labs',url:'/labs.html',description:'Practice hands-on'},
 {title:'Exams',url:'/exams.html',description:'Test your knowledge'},
 {title:'Certificates',url:'/certificates.html',description:'View achievements'},
 {title:'Community',url:'/community.html',description:'Connect with learners'},
 {title:'Leaderboard',url:'/leaderboard.html',description:'Explore rankings'},
 {title:'Blog',url:'/blog.html',description:'Read articles'},
 {title:'Pricing',url:'/pricing.html',description:'Explore plans'},
 {title:'Solutions',url:'/solutions.html',description:'Explore solutions'},
 {title:'Contact',url:'/contact.html',description:'Get in touch'},
 {title:'Admin',url:'/admin.html',description:'Open administration'}
 ];
}
bootstrapApplication(App).catch(console.error);
