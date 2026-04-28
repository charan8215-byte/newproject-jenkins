<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>NexusShop — Premium E‑Commerce</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">
<style>
:root{
  --ink:#0d0d0d;
  --cream:#f7f4ef;
  --gold:#c9a84c;
  --gold-lt:#e8d18a;
  --rust:#e05a2b;
  --card:#ffffff;
  --muted:#7a7068;
  --surface:#f2ede6;
  --r:16px;
  --container:1240px;
}
*{box-sizing:border-box;margin:0;padding:0}
html,body{height:100%;scroll-behavior:smooth}
body{font-family:'DM Sans',system-ui,sans-serif;color:var(--ink);background:var(--cream);-webkit-font-smoothing:antialiased;line-height:1.5;overflow-x:hidden}
a{color:inherit;text-decoration:none}
img{display:block}

body::before{
  content:'';position:fixed;inset:0;pointer-events:none;z-index:9999;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='300' height='300'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.75' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='300' height='300' filter='url(%23n)' opacity='.03'/%3E%3C/svg%3E");
  opacity:.4;
}

.container{width:100%;max-width:var(--container);margin:0 auto;padding:0 28px}

header{
  position:sticky;top:0;z-index:100;
  background:rgba(247,244,239,.92);
  backdrop-filter:blur(12px);
  border-bottom:1px solid rgba(201,168,76,.15);
}
.header-inner{display:flex;align-items:center;justify-content:space-between;gap:16px;padding:18px 0}
.brand{
  font-family:'Syne',sans-serif;font-weight:800;font-size:22px;letter-spacing:-.02em;
  display:flex;align-items:center;gap:6px;
}
.brand-dot{width:9px;height:9px;border-radius:50%;background:var(--gold);display:inline-block;margin-bottom:2px}
nav.main-nav ul{display:flex;gap:4px;list-style:none;align-items:center}
nav.main-nav li a{
  padding:8px 14px;border-radius:999px;font-size:14px;font-weight:500;color:var(--muted);
  transition:background .18s,color .18s;
}
nav.main-nav li a:hover{background:var(--surface);color:var(--ink)}
.search-wrap{
  display:flex;align-items:center;gap:8px;
  background:var(--surface);border:1px solid rgba(201,168,76,.2);
  padding:9px 16px;border-radius:999px;min-width:240px;
}
.search-wrap input{border:0;background:transparent;outline:none;width:100%;font-size:14px;font-family:'DM Sans',sans-serif}
.icon-btn{background:transparent;border:0;cursor:pointer;color:var(--muted);font-size:15px;transition:color .15s}
.icon-btn:hover{color:var(--gold)}
.cart-pill{
  display:flex;align-items:center;gap:8px;
  background:var(--ink);color:var(--cream);
  padding:9px 18px;border-radius:999px;font-weight:600;font-size:14px;
  cursor:pointer;transition:background .18s;
}
.cart-pill:hover{background:#1f1f1f}
.cart-pill .cart-count{
  background:var(--gold);color:var(--ink);
  font-size:11px;font-weight:800;min-width:20px;height:20px;
  border-radius:50%;display:inline-grid;place-items:center;
}
.mobile-toggle{display:none;border:0;background:transparent;font-size:20px;cursor:pointer}

.hero{
  position:relative;overflow:hidden;
  min-height:540px;display:flex;align-items:center;
  background:var(--ink);color:var(--cream);
  border-radius:0 0 40px 40px;
  margin-bottom:64px;
}
.hero-bg{
  position:absolute;inset:0;
  background:
    radial-gradient(ellipse 60% 70% at 80% 40%, rgba(201,168,76,.18), transparent),
    url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80') center/cover no-repeat;
  opacity:.55;
}
.hero-content{position:relative;z-index:2;max-width:640px;padding:80px 0}
.hero-eyebrow{
  display:inline-flex;align-items:center;gap:8px;
  background:rgba(201,168,76,.15);border:1px solid rgba(201,168,76,.35);
  color:var(--gold-lt);font-size:12px;font-weight:600;letter-spacing:.1em;text-transform:uppercase;
  padding:6px 14px;border-radius:999px;margin-bottom:24px;
}
.hero h1{
  font-family:'Syne',sans-serif;font-weight:800;font-size:clamp(38px,5vw,62px);
  line-height:1.05;letter-spacing:-.03em;margin-bottom:18px;
}
.hero h1 em{font-style:normal;color:var(--gold)}
.hero p{font-size:17px;color:rgba(247,244,239,.75);max-width:480px;margin-bottom:36px;font-weight:300}
.btn-group{display:flex;gap:12px;flex-wrap:wrap}
.btn{
  display:inline-flex;align-items:center;gap:10px;
  padding:13px 24px;border-radius:999px;font-weight:600;font-size:15px;
  cursor:pointer;border:0;transition:all .2s;font-family:'DM Sans',sans-serif;
}
.btn-gold{background:var(--gold);color:var(--ink)}
.btn-gold:hover{background:var(--gold-lt)}
.btn-outline{background:transparent;border:2px solid rgba(247,244,239,.25);color:var(--cream)}
.btn-outline:hover{border-color:rgba(247,244,239,.6)}
.hero-badge{
  position:absolute;right:80px;bottom:60px;z-index:3;
  background:var(--gold);color:var(--ink);
  width:110px;height:110px;border-radius:50%;
  display:flex;flex-direction:column;align-items:center;justify-content:center;
  font-family:'Syne',sans-serif;font-weight:800;font-size:13px;text-align:center;
  line-height:1.2;box-shadow:0 20px 40px rgba(201,168,76,.35);
  animation:float 3s ease-in-out infinite;
}
@keyframes float{0%,100%{transform:translateY(0)}50%{transform:translateY(-10px)}}

.section{padding:56px 0}
.section-head{margin-bottom:40px}
.section-label{
  display:inline-flex;align-items:center;gap:6px;
  font-size:11px;font-weight:700;letter-spacing:.12em;text-transform:uppercase;
  color:var(--gold);margin-bottom:10px;
}
.section-label::before{content:'';width:24px;height:2px;background:var(--gold)}
.section-head h2{
  font-family:'Syne',sans-serif;font-weight:800;font-size:clamp(28px,3vw,38px);
  letter-spacing:-.02em;line-height:1.1;
}
.section-head p{color:var(--muted);margin-top:8px;font-size:15px}

.categories-grid{
  display:grid;grid-template-columns:repeat(6,1fr);gap:14px;
}
.cat-card{
  background:var(--card);border-radius:20px;
  padding:24px 16px;text-align:center;
  box-shadow:0 2px 12px rgba(13,13,13,.06);
  cursor:pointer;border:1.5px solid transparent;
  transition:transform .2s,border-color .2s,box-shadow .2s;
  position:relative;overflow:hidden;
}
.cat-card::before{
  content:'';position:absolute;inset:0;
  background:linear-gradient(135deg,rgba(201,168,76,.06),transparent);
  opacity:0;transition:opacity .2s;
}
.cat-card:hover{transform:translateY(-6px);border-color:rgba(201,168,76,.4);box-shadow:0 16px 36px rgba(13,13,13,.1)}
.cat-card:hover::before{opacity:1}
.cat-icon{
  width:52px;height:52px;border-radius:14px;
  background:linear-gradient(135deg,#f7f4ef,#ede8df);
  display:grid;place-items:center;margin:0 auto 12px;font-size:22px;color:var(--gold);
  transition:background .2s;
}
.cat-card:hover .cat-icon{background:linear-gradient(135deg,rgba(201,168,76,.15),rgba(201,168,76,.05))}
.cat-card h4{font-size:13px;font-weight:600;margin-bottom:4px}
.cat-card span{font-size:11px;color:var(--muted)}

.products-grid{
  display:grid;grid-template-columns:repeat(4,1fr);gap:20px;
}
.product{
  background:var(--card);border-radius:20px;
  overflow:hidden;display:flex;flex-direction:column;
  box-shadow:0 2px 14px rgba(13,13,13,.06);
  transition:transform .22s,box-shadow .22s;
  border:1.5px solid transparent;
}
.product:hover{transform:translateY(-6px);box-shadow:0 24px 48px rgba(13,13,13,.1);border-color:rgba(201,168,76,.25)}
.product-img-wrap{position:relative;overflow:hidden}
.product-img-wrap img{width:100%;height:210px;object-fit:cover;transition:transform .4s ease}
.product:hover .product-img-wrap img{transform:scale(1.06)}
.product-badge{
  position:absolute;top:12px;left:12px;
  padding:5px 10px;border-radius:8px;font-size:11px;font-weight:700;
}
.badge-new{background:var(--ink);color:var(--cream)}
.badge-sale{background:var(--rust);color:white}
.wish-float{
  position:absolute;top:12px;right:12px;
  width:34px;height:34px;border-radius:50%;background:white;border:0;
  display:grid;place-items:center;cursor:pointer;box-shadow:0 4px 12px rgba(0,0,0,.12);
  font-size:14px;color:var(--muted);transition:color .15s,transform .15s;
}
.wish-float:hover{color:var(--rust);transform:scale(1.1)}
.product-body{padding:16px;display:flex;flex-direction:column;gap:8px;flex:1}
.product-cat{font-size:11px;font-weight:600;letter-spacing:.08em;text-transform:uppercase;color:var(--gold)}
.product h5{font-size:15px;font-weight:600;line-height:1.3}
.stars{color:#f5b800;font-size:12px}
.stars span{color:var(--muted);font-size:11px;margin-left:4px}
.price-row{display:flex;align-items:center;justify-content:space-between;margin-top:4px}
.price{font-family:'Syne',sans-serif;font-weight:700;font-size:18px}
.old-price{color:var(--muted);text-decoration:line-through;font-size:13px;margin-left:6px}
.add-btn{
  width:100%;background:var(--ink);color:var(--cream);
  border:0;padding:12px;border-radius:12px;font-weight:600;font-size:14px;
  cursor:pointer;display:flex;align-items:center;justify-content:center;gap:8px;
  transition:background .18s,transform .1s;font-family:'DM Sans',sans-serif;
  margin-top:auto;
}
.add-btn:hover{background:#1f1f1f}
.add-btn:active{transform:scale(.97)}

.deal-wrap{
  display:grid;grid-template-columns:1fr 1fr;
  background:var(--ink);color:var(--cream);
  border-radius:28px;overflow:hidden;
  box-shadow:0 24px 56px rgba(13,13,13,.15);
}
.deal-img{position:relative}
.deal-img img{width:100%;height:420px;object-fit:cover;opacity:.85}
.deal-img::after{
  content:'';position:absolute;inset:0;
  background:linear-gradient(90deg,transparent 60%,var(--ink));
}
.deal-content{padding:48px 40px;display:flex;flex-direction:column;justify-content:center;gap:18px}
.deal-label{
  display:inline-flex;align-items:center;gap:6px;
  background:rgba(201,168,76,.15);border:1px solid rgba(201,168,76,.3);
  color:var(--gold-lt);font-size:11px;font-weight:700;letter-spacing:.1em;text-transform:uppercase;
  padding:6px 14px;border-radius:999px;width:fit-content;
}
.deal-content h3{font-family:'Syne',sans-serif;font-weight:800;font-size:32px;letter-spacing:-.02em;line-height:1.1}
.deal-content p{color:rgba(247,244,239,.65);font-size:15px;font-weight:300}
.deal-price{display:flex;align-items:baseline;gap:10px}
.deal-price .price{font-size:40px}
.deal-price .old-price{font-size:18px;color:rgba(247,244,239,.4)}
.deal-discount{
  background:var(--rust);color:white;
  padding:6px 12px;border-radius:8px;font-weight:700;font-size:14px;
}
.timer{display:flex;gap:10px}
.time-box{
  background:rgba(255,255,255,.07);border:1px solid rgba(255,255,255,.08);
  padding:14px 18px;border-radius:12px;min-width:72px;text-align:center;
}
.time-box .num{font-family:'Syne',sans-serif;font-size:26px;font-weight:800;line-height:1}
.time-box .lbl{font-size:11px;opacity:.6;margin-top:4px;letter-spacing:.08em;text-transform:uppercase}

.test-scroller{display:flex;gap:16px;overflow-x:auto;padding:8px 4px;scroll-snap-type:x mandatory;scrollbar-width:none}
.test-scroller::-webkit-scrollbar{display:none}
.testimonial{
  min-width:320px;background:var(--card);padding:24px;
  border-radius:20px;box-shadow:0 4px 20px rgba(13,13,13,.06);
  scroll-snap-align:start;border:1.5px solid rgba(13,13,13,.05);
}
.test-stars{color:var(--gold);font-size:14px;margin-bottom:12px}
.testimonial blockquote{font-size:15px;line-height:1.6;color:#333;font-weight:300;margin-bottom:18px}
.test-author{display:flex;align-items:center;gap:12px}
.test-avatar{width:42px;height:42px;border-radius:50%;object-fit:cover}
.test-name{font-weight:600;font-size:14px}
.test-role{font-size:12px;color:var(--muted)}

.newsletter-wrap{
  background:linear-gradient(135deg,#1a1208,#0d0d0d);
  border-radius:28px;padding:56px 48px;color:white;
  display:grid;grid-template-columns:1fr 1fr;gap:40px;align-items:center;
  border:1px solid rgba(201,168,76,.18);position:relative;overflow:hidden;
}
.newsletter-wrap::before{
  content:'';position:absolute;top:-60px;right:-60px;
  width:300px;height:300px;border-radius:50%;
  background:radial-gradient(circle,rgba(201,168,76,.12),transparent 70%);
}
.nl-text h3{font-family:'Syne',sans-serif;font-weight:800;font-size:30px;letter-spacing:-.02em;margin-bottom:10px}
.nl-text p{color:rgba(255,255,255,.6);font-size:15px;font-weight:300}
.nl-form{display:flex;gap:10px;flex-direction:column}
.nl-input-row{display:flex;gap:10px}
.nl-form input{
  flex:1;padding:14px 20px;border-radius:999px;border:1px solid rgba(201,168,76,.25);
  background:rgba(255,255,255,.06);color:white;font-size:14px;outline:none;
  font-family:'DM Sans',sans-serif;
}
.nl-form input::placeholder{color:rgba(255,255,255,.4)}
.nl-form input:focus{border-color:rgba(201,168,76,.6)}

footer{margin-top:48px;padding:48px 0 24px;border-top:1px solid rgba(13,13,13,.08)}
.footer-grid{display:grid;grid-template-columns:1.5fr 1fr 1fr 1fr;gap:40px}
.footer-brand{font-family:'Syne',sans-serif;font-weight:800;font-size:20px;margin-bottom:14px}
.footer-desc{color:var(--muted);font-size:14px;line-height:1.7;max-width:280px}
.footer-social{display:flex;gap:10px;margin-top:20px}
.social-btn{
  width:36px;height:36px;border-radius:50%;
  background:var(--surface);border:1px solid rgba(13,13,13,.08);
  display:grid;place-items:center;font-size:14px;color:var(--muted);
  transition:background .15s,color .15s;
}
.social-btn:hover{background:var(--gold);color:white;border-color:transparent}
.footer-col h5{font-family:'Syne',sans-serif;font-weight:700;font-size:15px;margin-bottom:16px}
.footer-links{display:flex;flex-direction:column;gap:10px}
.footer-links a{font-size:14px;color:var(--muted);transition:color .15s}
.footer-links a:hover{color:var(--ink)}
.footer-bottom{
  margin-top:40px;padding-top:20px;border-top:1px solid rgba(13,13,13,.06);
  display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;
  font-size:13px;color:var(--muted);
}

#mobileMenu{display:none;background:var(--cream);border-top:1px solid rgba(201,168,76,.15)}
#mobileMenu nav ul{list-style:none;padding:12px 0;display:flex;flex-direction:column;gap:4px}
#mobileMenu nav ul li a{display:block;padding:10px 0;font-weight:500;border-bottom:1px solid rgba(13,13,13,.05)}

.fade-up{opacity:0;transform:translateY(24px);animation:fadeUp .55s ease forwards}
@keyframes fadeUp{to{opacity:1;transform:translateY(0)}}
.stagger>*{opacity:0;transform:translateY(20px);animation:fadeUp .5s ease forwards}
.stagger>*:nth-child(1){animation-delay:.05s}
.stagger>*:nth-child(2){animation-delay:.12s}
.stagger>*:nth-child(3){animation-delay:.19s}
.stagger>*:nth-child(4){animation-delay:.26s}
.stagger>*:nth-child(5){animation-delay:.33s}
.stagger>*:nth-child(6){animation-delay:.4s}
.stagger>*:nth-child(7){animation-delay:.47s}
.stagger>*:nth-child(8){animation-delay:.54s}

@media(max-width:1100px){
  .categories-grid{grid-template-columns:repeat(3,1fr)}
  .products-grid{grid-template-columns:repeat(3,1fr)}
  .footer-grid{grid-template-columns:1fr 1fr}
}
@media(max-width:860px){
  nav.main-nav{display:none}
  .mobile-toggle{display:inline-block}
  .products-grid{grid-template-columns:repeat(2,1fr)}
  .categories-grid{grid-template-columns:repeat(3,1fr)}
  .deal-wrap{grid-template-columns:1fr}
  .deal-img img{height:260px}
  .newsletter-wrap{grid-template-columns:1fr;padding:36px 28px}
  .hero-badge{display:none}
}
@media(max-width:600px){
  .hero h1{font-size:32px}
  .hero-content{padding:56px 0}
  .products-grid{grid-template-columns:1fr}
  .categories-grid{grid-template-columns:repeat(2,1fr)}
  .footer-grid{grid-template-columns:1fr}
  .nl-input-row{flex-direction:column}
  .search-wrap{display:none}
}
</style>
</head>
<body>

<header>
  <div class="container header-inner">
    <div style="display:flex;align-items:center;gap:18px">
      <button class="mobile-toggle" id="mobileToggle"><i class="fas fa-bars"></i></button>
      <a class="brand" href="#">
        <span class="brand-dot"></span>NexusShop
      </a>
    </div>
    <nav class="main-nav">
      <ul>
        <li><a href="#">Home</a></li>
        <li><a href="#">Categories</a></li>
        <li><a href="#">Trending</a></li>
        <li><a href="#deals">Deals</a></li>
        <li><a href="#about">About</a></li>
      </ul>
    </nav>
    <div style="display:flex;align-items:center;gap:12px">
      <div class="search-wrap">
        <i class="fas fa-search" style="color:var(--muted);font-size:13px"></i>
        <input type="search" id="searchInput" placeholder="Search products…">
        <button class="icon-btn" id="searchBtn"><i class="fas fa-arrow-right"></i></button>
      </div>
      <a class="icon-btn" href="#"><i class="far fa-user"></i></a>
      <a class="icon-btn" href="#"><i class="far fa-heart"></i></a>
      <button class="cart-pill" id="cartBtn">
        <i class="fas fa-bag-shopping"></i>
        Cart <span class="cart-count" id="cartCount">0</span>
      </button>
    </div>
  </div>
  <div id="mobileMenu">
    <div class="container">
      <nav><ul>
        <li><a href="#">Home</a></li>
        <li><a href="#">Categories</a></li>
        <li><a href="#">Trending</a></li>
        <li><a href="#deals">Deals</a></li>
        <li><a href="#about">About</a></li>
      </ul></nav>
    </div>
  </div>
</header>

<main>
  <section class="hero">
    <div class="hero-bg"></div>
    <div class="container">
      <div class="hero-content fade-up">
        <div class="hero-eyebrow"><i class="fas fa-bolt"></i> Summer Collection 2026</div>
        <h1>Premium Picks<br>Crafted for <em>You</em></h1>
        <p>Discover the latest in fashion, technology and lifestyle — curated with taste. Free shipping on orders over $80.</p>
        <div class="btn-group">
          <button class="btn btn-gold" id="shopNow">Shop Now <i class="fas fa-arrow-right"></i></button>
          <button class="btn btn-outline" id="exploreDeals">Explore Deals</button>
        </div>
      </div>
    </div>
    <div class="hero-badge">UP TO<br>40%<br>OFF</div>
  </section>

  <section class="section container">
    <div class="section-head fade-up">
      <div class="section-label">Browse</div>
      <h2>Shop by Category</h2>
      <p>Explore our curated range across every lifestyle need.</p>
    </div>
    <div class="categories-grid stagger" id="categoriesGrid"></div>
  </section>

  <section class="section container" id="productsSection">
    <div class="section-head fade-up">
      <div class="section-label">Trending</div>
      <h2>Trending Products</h2>
      <p>Popular picks based on recent customer activity.</p>
    </div>
    <div class="products-grid stagger" id="productsGrid"></div>
  </section>

  <section id="deals" class="section container">
    <div class="section-head fade-up">
      <div class="section-label">Flash Sale</div>
      <h2>Deal of the Day</h2>
    </div>
    <div class="deal-wrap fade-up">
      <div class="deal-img">
        <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80" alt="MacBook Air M2">
      </div>
      <div class="deal-content">
        <div class="deal-label"><i class="fas fa-fire"></i> Limited Time</div>
        <h3>MacBook Air M2</h3>
        <p>Thin, silent, and screaming fast — the M2 chip redefines what a laptop can be.</p>
        <div class="timer">
          <div class="time-box"><div class="num" id="dealDays">0</div><div class="lbl">Days</div></div>
          <div class="time-box"><div class="num" id="dealHours">00</div><div class="lbl">Hours</div></div>
          <div class="time-box"><div class="num" id="dealMinutes">00</div><div class="lbl">Mins</div></div>
          <div class="time-box"><div class="num" id="dealSeconds">00</div><div class="lbl">Secs</div></div>
        </div>
        <div class="deal-price">
          <span class="price" style="color:var(--cream)">$999</span>
          <span class="old-price">$1,199</span>
          <span class="deal-discount">-17%</span>
        </div>
        <p style="color:rgba(247,244,239,.5);font-size:13px">Only <strong style="color:var(--gold-lt)">12</strong> items left!</p>
        <button class="btn btn-gold" id="buyDeal" style="margin-top:8px;width:fit-content">Add to Cart <i class="fas fa-arrow-right"></i></button>
      </div>
    </div>
  </section>

  <section class="section container">
    <div class="section-head fade-up">
      <div class="section-label">Reviews</div>
      <h2>What Customers Say</h2>
      <p>Real reviews from verified buyers around the world.</p>
    </div>
    <div class="test-scroller" id="testimonials">
      <div class="testimonial">
        <div class="test-stars">★★★★★</div>
        <blockquote>"Fast shipping and excellent support. The product absolutely exceeded my expectations — I'm already ordering again!"</blockquote>
        <div class="test-author">
          <img class="test-avatar" src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80" alt="Ava Martin">
          <div><div class="test-name">Ava Martin</div><div class="test-role">Verified buyer</div></div>
        </div>
      </div>
      <div class="testimonial">
        <div class="test-stars">★★★★☆</div>
        <blockquote>"Great selection and the checkout was incredibly smooth. The packaging was beautiful — will definitely shop again."</blockquote>
        <div class="test-author">
          <img class="test-avatar" src="https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80" alt="Michael Lee">
          <div><div class="test-name">Michael Lee</div><div class="test-role">Frequent buyer</div></div>
        </div>
      </div>
      <div class="testimonial">
        <div class="test-stars">★★★★★</div>
        <blockquote>"The quality is unreal for the price. My order arrived in two days — perfectly packed. NexusShop is my go-to now."</blockquote>
        <div class="test-author">
          <img class="test-avatar" src="https://images.unsplash.com/photo-1499952127939-9bbf5af6c51c?auto=format&fit=crop&w=80&q=80" alt="Priya Sharma">
          <div><div class="test-name">Priya Sharma</div><div class="test-role">New customer</div></div>
        </div>
      </div>
      <div class="testimonial">
        <div class="test-stars">★★★★★</div>
        <blockquote>"Browsing was a joy — the filters are smart and the product photos are stunning. Found exactly what I needed."</blockquote>
        <div class="test-author">
          <img class="test-avatar" src="https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?auto=format&fit=crop&w=80&q=80" alt="James Cole">
          <div><div class="test-name">James Cole</div><div class="test-role">Verified buyer</div></div>
        </div>
      </div>
    </div>
  </section>

  <section class="section container">
    <div class="newsletter-wrap fade-up">
      <div class="nl-text">
        <div class="section-label" style="color:var(--gold-lt)">Newsletter</div>
        <h3>Stay in the Loop</h3>
        <p>Subscribe to receive exclusive offers, new arrivals, and insider tips — straight to your inbox.</p>
      </div>
      <div>
        <form class="nl-form" id="newsletterForm" onsubmit="return false">
          <div class="nl-input-row">
            <input id="newsletterEmail" type="email" placeholder="Your email address" required>
            <button class="btn btn-gold" id="subscribeBtn">Subscribe</button>
          </div>
          <div id="newsletterMsg" style="display:none;padding-left:4px;font-size:13px"></div>
        </form>
      </div>
    </div>
  </section>
</main>

<footer>
  <div class="container">
    <div class="footer-grid">
      <div>
        <div class="footer-brand"><span style="color:var(--gold)">●</span> NexusShop</div>
        <p class="footer-desc">A modern e-commerce experience built with craft and care. Premium products, delivered with intention.</p>
        <div class="footer-social">
          <a class="social-btn" href="#"><i class="fab fa-facebook-f"></i></a>
          <a class="social-btn" href="#"><i class="fab fa-x-twitter"></i></a>
          <a class="social-btn" href="#"><i class="fab fa-instagram"></i></a>
          <a class="social-btn" href="#"><i class="fab fa-pinterest-p"></i></a>
        </div>
      </div>
      <div>
        <h5>Company</h5>
        <div class="footer-links">
          <a href="#">About Us</a><a href="#">Careers</a><a href="#">Press</a><a href="#">Blog</a>
        </div>
      </div>
      <div>
        <h5>Support</h5>
        <div class="footer-links">
          <a href="#">Help Center</a><a href="#">Shipping & Returns</a><a href="#">Track Order</a><a href="#">Contact</a>
        </div>
      </div>
      <div>
        <h5>Legal</h5>
        <div class="footer-links">
          <a href="#">Privacy Policy</a><a href="#">Terms of Service</a><a href="#">Cookie Policy</a>
        </div>
      </div>
    </div>
    <div class="footer-bottom">
      <div>© <span id="year"></span> NexusShop. All rights reserved.</div>
      <div style="display:flex;gap:16px;align-items:center">
        <i class="fab fa-cc-visa" style="font-size:22px"></i>
        <i class="fab fa-cc-mastercard" style="font-size:22px"></i>
        <i class="fab fa-cc-paypal" style="font-size:22px"></i>
        <i class="fab fa-cc-apple-pay" style="font-size:22px"></i>
      </div>
    </div>
  </div>
</footer>

<script>
const CATEGORIES=[
  {id:'phones',name:'Smartphones',icon:'fa-mobile-screen-button',count:'42 items'},
  {id:'laptops',name:'Laptops',icon:'fa-laptop',count:'28 items'},
  {id:'clothing',name:'Clothing',icon:'fa-shirt',count:'135 items'},
  {id:'gadgets',name:'Gadgets',icon:'fa-headphones',count:'61 items'},
  {id:'footwear',name:'Footwear',icon:'fa-shoe-prints',count:'77 items'},
  {id:'accessories',name:'Accessories',icon:'fa-watch',count:'94 items'}
];
const PRODUCTS=[
  {id:1,title:'iPhone 14 Pro Max',price:1099,oldPrice:1199,rating:5,reviews:128,badge:'New',badgeType:'badge-new',img:'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80',category:'phones'},
  {id:2,title:'MacBook Pro 14"',price:1999,rating:4,reviews:86,img:'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80',category:'laptops'},
  {id:3,title:'Apple Watch S8',price:349,oldPrice:399,rating:5,reviews:214,badge:'-25%',badgeType:'badge-sale',img:'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80',category:'accessories'},
  {id:4,title:'Nike Air Max 270',price:150,rating:4,reviews:53,img:'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80',category:'footwear'},
  {id:5,title:'Sony A7 IV Camera',price:2499,rating:5,reviews:42,img:'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80',category:'gadgets'},
  {id:6,title:'Chanel No. 5',price:120,rating:5,reviews:189,img:'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80',category:'accessories'},
  {id:7,title:'Travel Backpack',price:79,oldPrice:99,rating:4,reviews:67,badge:'Sale',badgeType:'badge-sale',img:'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=600&q=80',category:'accessories'},
  {id:8,title:'Sony WH-1000XM5',price:399,rating:5,reviews:156,img:'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80',category:'gadgets'}
];

const $=id=>document.getElementById(id);
let cartCount=0;
const cartEl=$('cartCount');
function updateCart(){cartEl.textContent=cartCount}
function esc(t){return String(t).replace(/[&<>"']/g,s=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[s]))}

function renderCategories(){
  const g=$('categoriesGrid');g.innerHTML='';
  CATEGORIES.forEach(c=>{
    const d=document.createElement('div');d.className='cat-card';
    d.innerHTML=`<div class="cat-icon"><i class="fas ${c.icon}"></i></div><h4>${c.name}</h4><span>${c.count}</span>`;
    d.onclick=()=>{$('searchInput').value=c.name;filterProducts(c.name);$('productsSection').scrollIntoView({behavior:'smooth',block:'start'})};
    g.appendChild(d);
  });
}

function renderProducts(list){
  const g=$('productsGrid');g.innerHTML='';
  if(!list.length){g.innerHTML='<p style="color:var(--muted);padding:20px;grid-column:1/-1">No products found.</p>';return}
  list.forEach(p=>{
    const el=document.createElement('article');el.className='product';
    el.innerHTML=`
      <div class="product-img-wrap">
        <img src="${esc(p.img)}" alt="${esc(p.title)}" loading="lazy">
        ${p.badge?`<span class="product-badge ${p.badgeType||''}">${esc(p.badge)}</span>`:''}
        <button class="wish-float" aria-label="Wishlist"><i class="far fa-heart"></i></button>
      </div>
      <div class="product-body">
        <div class="product-cat">${esc(p.category)}</div>
        <h5>${esc(p.title)}</h5>
        <div class="stars">${'★'.repeat(Math.round(p.rating))}${'☆'.repeat(5-Math.round(p.rating))} <span>(${p.reviews})</span></div>
        <div class="price-row">
          <div><span class="price">$${p.price.toLocaleString()}</span>${p.oldPrice?`<span class="old-price">$${p.oldPrice.toLocaleString()}</span>`:''}</div>
        </div>
        <button class="add-btn" data-id="${p.id}"><i class="fas fa-cart-plus"></i> Add to Cart</button>
      </div>`;
    g.appendChild(el);
  });
  g.querySelectorAll('.add-btn').forEach(btn=>btn.addEventListener('click',()=>addToCart(+btn.dataset.id)));
  g.querySelectorAll('.wish-float').forEach(btn=>btn.addEventListener('click',function(){
    const active=this.dataset.active==='1';
    this.dataset.active=active?'0':'1';
    this.style.color=active?'':'var(--rust)';
    this.querySelector('i').className=active?'far fa-heart':'fas fa-heart';
  }));
}

function addToCart(id){
  const p=PRODUCTS.find(x=>x.id===id);if(!p)return;
  cartCount++;updateCart();
  const btn=document.querySelector(`.add-btn[data-id="${id}"]`);
  if(btn){const o=btn.innerHTML;btn.innerHTML='<i class="fas fa-check"></i> Added!';btn.disabled=true;setTimeout(()=>{btn.innerHTML=o;btn.disabled=false},1400)}
}

function filterProducts(q){
  const t=(q||'').trim().toLowerCase();
  renderProducts(t?PRODUCTS.filter(p=>p.title.toLowerCase().includes(t)||p.category.toLowerCase().includes(t)):PRODUCTS);
}

$('searchBtn').onclick=()=>filterProducts($('searchInput').value);
$('searchInput').addEventListener('keydown',e=>e.key==='Enter'&&filterProducts(e.target.value));
$('mobileToggle').onclick=()=>{const m=$('mobileMenu');m.style.display=m.style.display==='block'?'none':'block'};

$('newsletterForm').addEventListener('submit',e=>{
  e.preventDefault();
  const email=$('newsletterEmail').value.trim();
  const msg=$('newsletterMsg');
  if(!email||!email.includes('@')){msg.style.display='block';msg.textContent='Please enter a valid email.';msg.style.color='#ff8b8b';return}
  msg.style.display='block';msg.style.color='var(--gold-lt)';msg.textContent='🎉 You\'re subscribed!';
  $('newsletterEmail').value='';
  setTimeout(()=>msg.style.display='none',3000);
});

(function(){
  const target=new Date(Date.now()+(24*60+36)*60*1000);
  function tick(){
    const d=target-new Date();if(d<=0)return;
    $('dealDays').textContent=Math.floor(d/86400000);
    $('dealHours').textContent=String(Math.floor(d%86400000/3600000)).padStart(2,'0');
    $('dealMinutes').textContent=String(Math.floor(d%3600000/60000)).padStart(2,'0');
    $('dealSeconds').textContent=String(Math.floor(d%60000/1000)).padStart(2,'0');
  }
  tick();setInterval(tick,1000);
})();

$('shopNow').onclick=()=>$('productsSection').scrollIntoView({behavior:'smooth'});
$('exploreDeals').onclick=()=>$('deals').scrollIntoView({behavior:'smooth'});
$('buyDeal').onclick=()=>{cartCount++;updateCart()};

renderCategories();renderProducts(PRODUCTS);updateCart();
$('year').textContent=new Date().getFullYear();
</script>
</body>
</html>
