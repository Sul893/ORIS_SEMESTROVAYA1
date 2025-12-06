<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Departure Hoodie — Jun Shop</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Times New Roman', Times, serif;
            background-color: #f6f1e9;
            color: #4F200D;
        }

        .content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
            position: relative;
        }


        .product_hero {
            position: relative;
            width: 50%;
            float: left;
            padding-right: 2rem;
        }

        #main_photo {
            width: 100%;
            height: 650px;
            object-fit: cover;
            border-radius: 0.5rem;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .product_info {
            position: relative;
            width: 50%;
            float: left;
            top: 4rem;
        }

        #product_name {
            position: relative;
            margin-top: 0;
            font-size: 3rem;
            color: #4F200D;
            font-family: 'Playfair Display', serif;
            font-weight: bold;
        }

        #product_collection {
            position: relative;
            margin-top: -1rem;
            font-size: 1.3rem;
            color: #ffd93d;
            text-transform: uppercase;
            letter-spacing: 3px;
        }

        #product_price {
            position: relative;
            margin-top: 1.5rem;
            font-size: 2.2rem;
            font-weight: bold;
            color: #4F200D;
        }

        .product_desc {
            position: relative;
            margin-top: 2rem;
            font-size: 1.1rem;
            line-height: 1.8;
            color: #555;
        }


        .color_section, .size_section {
            position: relative;
            margin-top: 3rem;
        }

        .label {
            position: relative;
            margin-bottom: 1rem;
            font-weight: bold;
        }

        .colors, .sizes {
            position: relative;
        }

        .color_box, .size_box {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 50px;
            margin-right: 1rem;
            border: 2px solid #ddd;
            border-radius: 50%;
            cursor: pointer;
        }

        .size_box {
            width: 60px;
            height: 60px;
            border-radius: 0.5rem;
            background-color: white;
            text-align: center;
            line-height: 60px;
            font-weight: bold;
        }

        .color_box.active, .size_box.active {
            border-color: #ffd93d;
            box-shadow: 0 0 10px rgba(255,217,61,0.5);
        }


        #add_to_cart {
            position: relative;
            margin-top: 4rem;
            left: 0;
            padding: 1.2rem 3rem;
            background-color: transparent;
            color: #4F200D;
            border: 2px solid #4F200D;
            border-radius: 0.5rem;
            font-size: 1.3rem;
            cursor: pointer;
            font-family: 'Playfair Display', serif;
            width: 100%;
        }

        #add_to_cart:hover {
            background-color: #4F200D;
            color: #f6f1e9;
        }

        #buy_now {
            position: relative;
            margin-top: 1rem;
            padding: 1.2rem 3rem;
            background-color: #ffd93d;
            color: #4F200D;
            border: none;
            border-radius: 0.5rem;
            font-size: 1.3rem;
            cursor: pointer;
            font-family: 'Playfair Display', serif;
            width: 100%;
        }


        .product_tabs {
            position: relative;
            margin-top: 8rem;
            clear: both;
            text-align: center;
        }

        .tab_title {
            position: relative;
            display: inline-block;
            margin: 0 2rem;
            font-size: 1.5rem;
            color: #999;
            cursor: pointer;
            padding-bottom: 0.5rem;
        }

        .tab_title.active {
            color: #4F200D;
            border-bottom: 3px solid #ffd93d;
        }

        .tab_content {
            position: relative;
            margin-top: 3rem;
            font-size: 1.1rem;
            color: #555;
            max-width: 800px;
            margin-left: auto;
            margin-right: auto;
            text-align: left;
        }


        .related_products {
            position: relative;
            margin-top: 6rem;
            text-align: center;
        }

        .related_title {
            font-size: 2.5rem;
            color: #4F200D;
            font-family: 'Playfair Display', serif;
            margin-bottom: 3rem;
        }

        .product_card {
            position: relative;
            display: inline-block;
            width: 30%;
            margin: 0 1.5%;
            background-color: white;
            border-radius: 0.5rem;
            padding: 1rem;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            vertical-align: top;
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
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="content">
        <c:forEach var="product" items="${products}">
            <div class="product-card">
                <h3>${product.name}</h3>
                <p>${product.description}</p>
                <p>Цена: ${product.price}</p>
            </div>
        </c:forEach>
    </div>
</body>
</html>