<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Modern Shop UI</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">

<style>

:root{
    --bg:#f4f7fb;
    --primary:#0a2540;
    --accent:#0066ff;
    --accent2:#00c6ff;
}

*{box-sizing:border-box}

body{
    margin:0;
    font-family:Inter;
    background:var(--bg);
}

/* HEADER */
header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:16px 40px;
    background:rgba(255,255,255,0.7);
    backdrop-filter:blur(10px);
    position:sticky;
    top:0;
}

.logo{
    font-family:Poppins;
    font-size:20px;
    font-weight:700;
}

.search{
    background:#eef2f7;
    padding:10px 16px;
    border-radius:50px;
    width:280px;
}

.search input{
    border:none;
    background:none;
    outline:none;
    width:100%;
}

/* HERO */
.hero{
    background:linear-gradient(135deg,#0066ff,#00c6ff);
    color:white;
    text-align:center;
    padding:80px 20px;
}

.hero h1{
    font-size:48px;
}

.hero p{
    opacity:.9;
}

.btn{
    padding:12px 20px;
    border:none;
    border-radius:30px;
    margin-top:20px;
    background:white;
    color:#0066ff;
    font-weight:600;
    cursor:pointer;
    transition:.3s;
}

.btn:hover{
    transform:translateY(-3px);
}

/* GRID */
.container{
    max-width:1200px;
    margin:auto;
    padding:40px 20px;
}

.grid{
    display:grid;
    gap:20px;
}

.products{
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
}

/* CARD */
.card{
    background:rgba(255,255,255,0.7);
    backdrop-filter:blur(10px);
    border-radius:16px;
    overflow:hidden;
    transition:.3s;
    box-shadow:0 10px 30px rgba(0,0,0,0.05);
}

.card:hover{
    transform:translateY(-10px) scale(1.02);
    box-shadow:0 25px 60px rgba(0,0,0,0.1);
}

.card img{
    width:100%;
    height:200px;
    object-fit:cover;
}

.card-body{
    padding:16px;
}

.price{
    font-weight:700;
    margin-top:8px;
}

.add-btn{
    width:100%;
    margin-top:10px;
    padding:10px;
    border:none;
    background:linear-gradient(135deg,#0066ff,#00c6ff);
    color:white;
    border-radius:10px;
    cursor:pointer;
    transition:.3s;
}

.add-btn:hover{
    transform:scale(1.05);
}

/* FOOTER */
footer{
    text-align:center;
    padding:30px;
    background:white;
}

</style>
</head>

<body>

<header>
    <div class="logo">ShopUI</div>

    <div class="search">
        <input type="text" placeholder="Search products...">
    </div>
</header>

<section class="hero">
    <h1>Premium Collection</h1>
    <p>Modern attractive UI for client demo</p>
    <button class="btn">Explore Now</button>
</section>

<div class="container">
    <h2>Trending Products</h2>

    <div class="grid products">

        <div class="card">
            <img src="https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb">
            <div class="card-body">
                <h4>Smartphone</h4>
                <div class="price">$999</div>
                <button class="add-btn">Add to Cart</button>
            </div>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1593642632823-8f785ba67e45">
            <div class="card-body">
                <h4>Laptop</h4>
                <div class="price">$1999</div>
                <button class="add-btn">Add to Cart</button>
            </div>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1526170375885">
            <div class="card-body">
                <h4>Camera</h4>
                <div class="price">$2499</div>
                <button class="add-btn">Add to Cart</button>
            </div>
        </div>

    </div>
</div>

<footer>
    © 2026 Modern UI
</footer>

</body>
</html>
