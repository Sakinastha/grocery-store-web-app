<?php
session_start();
require_once 'db.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Grocery Display</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="homepage.css">
    <link rel="stylesheet" href="favorites.css">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

    <!-- Header Section -->
    <div class="top-header">
        <div class="header-left">
            <img src="images/logo.png" alt="Logo" class="logo-top">
        </div>

        <div class="header-center">
            <input type="text" class="search-bar" placeholder="Search Grocery Products...">
        </div>

        <div class="header-right">
        <?php
if (isset($_SESSION['username'])) {
    echo '<a href="dashboard.php" class="active">Home</a>';
} else {
    echo '<a href="dashboard.php">Home</a>';
}
?>

            <a href="#">About</a>
            <a href="#">Contact</a>
            <a href="cart.php" class="cart-icon">🛒</a>

            <?php if (isset($_SESSION['username'])): ?>
                <div class="user-greeting">
                    <i class="fas fa-user-circle user-icon"></i>
                    <?php
                    $firstName = ucfirst(strtolower(explode(' ', $_SESSION['username'])[0]));
                    echo '<span>Hi, ' . htmlspecialchars($firstName) . '</span>';
                    ?>
                    <a href="logout.php" class="logout-link">(Logout)</a>
                </div>
            <?php else: ?>
                <div class="login-register">
                    <a href="login.html" class="btn">Log In</a>
                    <a href="signup.html" class="btn">Register</a>
                </div>
            <?php endif; ?>
        </div>
    </div>

    <!-- Line under header -->
    <hr class="header-line">

    <!-- Banner Section -->
    <div class="banner" style="width: 100%; max-width: 1600px; margin: 0 auto;">
    <img src="images/backgroundpic.png" alt="Vibrant food market with fresh produce" style="width: 100%; max-height: 500px; height: auto; object-fit: contain; display: block;">
</div>

    <!-- Products Section -->
    <div class="products">
        <h2>Grocery Display</h2>

        <?php
        $sql = "SELECT DISTINCT category FROM products ORDER BY category";
        $categories_result = $conn->query($sql);

        if (!$categories_result) {
            echo "<p style='color:red;'>SQL ERROR: " . $conn->error . "</p>";
        }

        if ($categories_result->num_rows > 0) {
            while ($category_row = $categories_result->fetch_assoc()) {
                $category = $category_row['category'];

                echo '<div class="product-section">';
                echo '<h3>' . htmlspecialchars($category) . '</h3>';
                echo '<div class="product-grid">';

                $sql_products = "SELECT * FROM products WHERE category = '$category' ORDER BY name";
                $products_result = $conn->query($sql_products);

                if ($products_result->num_rows > 0) {
                    while ($product = $products_result->fetch_assoc()) {
                        echo '<div class="product-card">';
                        echo '  <div class="product-image-box">';
                        echo '      <img src="' . htmlspecialchars($product['image_path']) . '" alt="' . htmlspecialchars($product['name']) . '">';
                        echo '  </div>';
                        echo '  <p style="color: #333; font-weight: bold; font-size: 16px; margin: 5px 0;">' . htmlspecialchars($product['name']) . '</p>';




                        if (!empty($product['description'])) {
                            echo '  <p class="product-description">' . htmlspecialchars($product['description']) . '</p>';
                        }

                        if (is_numeric($product['price'])) {
                            echo '  <p class="product-price">$' . number_format($product['price'], 2) . '</p>';
                        }

                        if (isset($_SESSION['username'])) {
                            // Logged-in users can add to cart
                            echo '  <form method="post" action="cart.php">';
                            echo '      <input type="hidden" name="product_id" value="' . $product['id'] . '">';
                            echo '      <button type="submit" class="add-to-cart">🛒 Add to Cart</button>';
                            echo '  </form>';
                        } else {
                            // Show disabled button or redirect message
                            echo '  <button class="add-to-cart" onclick="alert(\'Please log in to add items to cart.\')">🛒 Add to Cart</button>';
                        }
                        

                        echo '</div>'; // end product-card
                    }
                } else {
                    echo '<p>No products available in this category.</p>';
                }

                echo '</div>'; // end product-grid
                echo '</div>'; // end product-section
            }
        } else {
            echo '<p>No products available.</p>';
        }

        $conn->close();
        ?>
    </div>
</body>
</html>
