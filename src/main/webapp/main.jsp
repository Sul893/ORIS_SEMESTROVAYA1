<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Times New Roman', Times, serif;
            background-color: #f6f1e9;
            color: #4F200D;
        }

        .welcome_page {
            position: relative;
            height: 100vh;
            overflow: hidden;
            margin-bottom: 2rem;
        }

        #welcome_img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: -1000;
            position: absolute;
            top: 0;
        }

        .smooth_overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(43, 43, 43, 0.281);
            z-index: -100;
        }

        .gradient {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100vh;
            background: linear-gradient(to bottom, rgba(202, 202, 202, 0) 0%, rgba(255, 255, 255, 0.491) 70%, rgba(255, 255, 255, 1) 100%);
            z-index: 0;
        }

        #welcome_text1 {
            position: relative;
            margin-top: 25vh;
            text-align: center;
            color: #f6f1e9;
            font-size: 4rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
            z-index: 10;
        }

        #welcome_text2 {
            position: relative;
            text-align: center;
            color: #ffd93d;
            font-size: 4rem;
            margin-top: -1.5rem;
            font-weight: bold;
            z-index: 10;
        }

        #welcome_text3 {
            position: relative;
            text-align: center;
            color: #f6f1e9;
            font-size: 1.5rem;
            margin-top: 1rem;
            font-family: 'Playfair Display', serif;
            z-index: 10;
        }

        #shop_now_btn {
            position: relative;
            top: 4rem;
            left: 50%;
            transform: translateX(-50%);
            padding: 1rem 2.5rem;
            font-size: 1.25rem;
            background-color: #ffd93d;
            color: #4F200D;
            border: none;
            border-radius: 0.5rem;
            cursor: pointer;
            font-family: 'Playfair Display', serif;
            font-weight: bold;
            transition: background-color 0.3s;
            z-index: 10;
        }

        #shop_now_btn:hover {
            background-color: #ffcc00;
        }

        .featured_page {
            padding: 2rem 0;
            text-align: center;
        }

        .featured_title {
            font-size: 2.5rem;
            color: #4F200D;
            margin-bottom: 2rem;
            font-family: 'Playfair Display', serif;
        }

        .products_grid {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .product_card {
            width: 30%;
            background-color: white;
            border-radius: 0.5rem;
            padding: 1rem;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 1rem;
        }

        .product_img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 0.25rem;
        }

        .product_title {
            font-size: 1.2rem;
            margin: 0.5rem 0;
            color: #4F200D;
        }

        .product_price {
            font-size: 1.5rem;
            color: #ffd93d;
            font-weight: bold;
        }

        .product_btn {
            padding: 0.75rem 1.5rem;
            background-color: #ffd93d;
            color: #4F200D;
            border: none;
            border-radius: 0.25rem;
            cursor: pointer;
            margin-top: 0.5rem;
            font-family: 'Playfair Display', serif;
        }


        .category_section {
            padding: 3rem 0;
            text-align: center;
            background-color: #f6f1e9;
        }

        .category_title {
            font-size: 2.5rem;
            color: #4F200D;
            margin-bottom: 1rem;
            font-family: 'Playfair Display', serif;
        }

        .category_img {
            width: 80%;
            max-width: 600px;
            height: 300px;
            object-fit: cover;
            border-radius: 0.5rem;
            margin: 1rem auto;
        }

        .category_desc {
            font-size: 1.1rem;
            color: #4F200D;
            max-width: 600px;
            margin: 0 auto;
        }


        .footer_page {
            background-color: #4F200D;
            color: #f6f1e9;
            padding: 2rem;
            text-align: center;
        }

        .footer_links {
            margin-bottom: 1rem;
        }

        .footer_links a {
            color: #f6f1e9;
            margin: 0 1rem;
            text-decoration: none;
        }

        .footer_links a:hover {
            color: #ffd93d;
        }
        /* откуда вдохновлялся и тырил идеи :]
        https://colorhunt.co/palette/f6f1e9ffd93dff9a004f200d
        https://pl.pinterest.com/pin/5629568279595446/
        https://pl.pinterest.com/pin/34691859627866241/
        https://fonts.google.com/specimen/Playfair+Display
        https://www.youtube.com/watch?v=qyomWr_C_jA&t=19s
        https://www.youtube.com/watch?v=dQw4w9WgXcQ
        */

        @font-face {
          font-family: 'Playfair Display';
          src: url('../resources/fonts/PlayfairDisplay-Regular.ttf') format('truetype');
          font-weight: 400;
          font-style: normal;
        }

        body{
            background-color: #F6F1E9;
            color: #4F200D;
            margin:0;
        }

        h1 {
          font-family: 'Playfair Display', serif;
          font-size: 3.5rem;
          line-height: 1.2;
          font-weight: 700;
        }

        h2 {
          font-family: 'Playfair Display', serif;
          font-size: 2.5rem;
          line-height: 1.3;
          font-weight: 600;
        }

        h3 {
          font-family: 'Playfair Display', serif;
          font-size: 1.75rem;
          line-height: 1.4;
          font-weight: 600;
        }

        h4 {
          font-size: 1.25rem;
          line-height: 1.5;
          font-weight: 600;
        }

        p {
          font-size: 1rem;
          line-height: 1.6;
        }

        a {
          color: inherit;
          text-decoration: none;
        }

        * {
          box-sizing: border-box;
        }
    </style>
    <title>Jun Shop</title>
</head>
<body>
<div class="content">

    <div class="welcome_page">
        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4MkkzJbwpuaTfA9WXker-0dxRm359gwKAGV2_fYf6hfY4VH26" id="welcome_img" alt="Samurai Champloo background" />
        <div class="smooth_overlay"></div>
        <div class="gradient"></div>
        <h1 id="welcome_text1">Nujabes × Samurai Champloo</h1>
        <h1 id="welcome_text2">Fanmade Store</h1>
        <h3 id="welcome_text3">Vinyl • Apparel • Merch</h3>
        <button id="shop_now_btn">Shop Now</button>
    </div>

    <div class="featured_page">
        <h2 class="featured_title">Featured Products</h2>
        <div class="products_grid">
            <c:forEach var="product" items="${products}">
                <div class="product_card">
                    <img src="${product.imageUrl}" class="product_img" alt="${product.name}" />
                    <h3 class="product_title">${product.name}</h3>
                    <p class="product_price">$${product.price}</p>
                    <button class="product_btn">Add to Cart</button>
                </div>
            </c:forEach>
        </div>
    </div>

    <div class="category_section vinyl_page">
        <h2 class="category_title">Vinyl Collection</h2>
        <img src="vinyl_banner.jpg" class="category_img" alt="Vinyl banner" />
        <p class="category_desc">Discover rare Nujabes vinyls inspired by Samurai Champloo soundtracks.</p>
        <button id="shop_vinyl_btn" class="product_btn" style="margin-top: 1rem;">Explore Vinyl</button>
    </div>

    <div class="category_section merch_page">
        <h2 class="category_title">Apparel & Merch</h2>
        <img src="merch_banner.jpg" class="category_img" alt="Merch banner" />
        <p class="category_desc">T-shirts, hoodies, and accessories for true fans.</p>
        <button id="shop_merch_btn" class="product_btn" style="margin-top: 1rem;">Explore Merch</button>
    </div>

    <footer class="footer_page">
        <div class="footer_links">
            <a href="#">About</a>
            <a href="#">Contact</a>
            <a href="#">Shipping</a>
            <a href="#">Privacy</a>
        </div>
        <p>2025 Jun Shop - Fanmade with love.</p>
    </footer>
</div>
</body>
</html>
