<!doctype html>
<html lang="en">

<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>MyShop — Modern E-Commerce</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>

/* ===== UPDATED UI ONLY ===== */
:root {
    --bg: #f4f7fb;
    --primary: #0a2540;
    --accent: #0066ff;
    --accent2: #00c6ff;
    --muted: #6b7280;
    --card: rgba(255,255,255,0.8);
    --surface: #eef2f7;
    --radius: 14px;
}

body {
    margin: 0;
    font-family: Inter;
    background: var(--bg);
    color: var(--primary);
}

.container {
    max-width: 1200px;
    margin: auto;
    padding: 0 20px;
}

/* HEADER */
header {
    position: sticky;
    top: 0;
    backdrop-filter: blur(12px);
    background: rgba(255,255,255,0.75);
    border-bottom: 1px solid rgba(0,0,0,0.05);
}

.header-inner {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 14px 0;
}

.brand {
    font-family: Poppins;
    font-weight: 700;
}

/* SEARCH */
.search {
    background: var(--surface);
    padding: 10px 14px;
    border-radius: 999px;
}

.search input {
    border: none;
    outline: none;
    background: transparent;
}

/* HERO */
.hero {
    background: linear-gradient(135deg,#0066ff,#00c6ff);
    color: white;
    text-align: center;
    padding: 80px 20px;
}

.hero h1 {
    font-size: 48px;
}

.btn-primary {
    background: white;
    color: #0066ff;
    padding: 12px 20px;
    border-radius: 999px;
}

/* GRID */
.grid {
    display: grid;
    gap: 20px;
}

.categories {
    grid-template-columns: repeat(auto-fit,minmax(150px,1fr));
}

.products {
    grid-template-columns: repeat(auto-fit,minmax(250px,1fr));
}

/* CATEGORY */
.cat-card {
    background: white;
    padding: 20px;
    border-radius: 14px;
    transition: 0.3s;
}

.cat-card:hover {
    transform: translateY(-8px);
    background: linear-gradient(135deg,#0066ff,#00c6ff);
    color: white;
}

/* PRODUCT */
.product {
    background: var(--card);
    border-radius: 16px;
    overflow: hidden;
    transition: 0.3s;
}

.product:hover {
    transform: translateY(-10px);
}

.product img {
    width: 100%;
    height: 220px;
    object-fit: cover;
}

.product-body {
    padding: 12px;
}

.add-btn {
    width: 100%;
    padding: 10px;
    background: linear-gradient(135deg,#0066ff,#00c6ff);
    color: white;
    border: none;
    border-radius: 10px;
}

/* DEAL */
.deal {
    display: flex;
    background: white;
    border-radius: 16px;
    overflow: hidden;
}

.deal img {
    width: 50%;
}

/* FOOTER */
footer {
    text-align: center;
    padding: 30px;
}

</style>
</head>

<body>

<header>
<div class="container header-inner">
<div class="brand">NexusShop</div>

<div class="search">
<input type="search" id="searchInput" placeholder="Search products...">
</div>
</div>
</header>

<section class="hero">
<h1>Premium Collection</h1>
<p>Modern UI upgrade without removing features</p>
<button class="btn-primary">Shop Now</button>
</section>

<div class="container">

<h2>Categories</h2>
<div class="grid categories" id="categoriesGrid"></div>

<h2>Trending Products</h2>
<div class="grid products" id="productsGrid"></div>

</div>

<script>

/* ORIGINAL JS KEPT */

const PRODUCTS = [
{ id:1,title:'iPhone 14 Pro Max',price:1099,img:'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb' },
{ id:2,title:'MacBook Pro',price:1999,img:'https://images.unsplash.com/photo-1593642632823-8f785ba67e45' },
{ id:3,title:'Sony Camera',price:2499,img:'https://images.unsplash.com/photo-1526170375885' }
];

const productsGrid = document.getElementById('productsGrid');

function renderProducts(){
productsGrid.innerHTML='';
PRODUCTS.forEach(p=>{
const el=document.createElement('div');
el.className='product';

el.innerHTML=`
<img src="${p.img}">
<div class="product-body">
<h4>${p.title}</h4>
<p>$${p.price}</p>
<button class="add-btn">Add</button>
</div>
`;

productsGrid.appendChild(el);
});
}

renderProducts();

</script>

</body>
</html>
