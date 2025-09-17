<?php
require_once 'db.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Our Grocery Catalog</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="products">
        <h2>Our Grocery Catalog</h2>

        <?php
        $sql = "SELECT DISTINCT category FROM products ORDER BY category";
        $categories_result = $conn->query($sql);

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
                        echo '  <p class="product-name">' . htmlspecialchars($product['name']) . '</p>';

                        if (!empty($product['description'])) {
                            echo '  <p class="product-description">' . htmlspecialchars($product['description']) . '</p>';
                        }

                        if (is_numeric($product['price'])) {
                            echo '  <p class="product-price">$' . number_format($product['price'], 2) . '</p>';
                        }

                        // 🛒 Add to Cart Button
                        echo '  <form method="post" action="cart.php">';
                        echo '      <input type="hidden" name="product_id" value="' . $product['id'] . '">';
                        echo '      <button type="submit" class="add-to-cart">🛒 Add to Cart</button>';
                        echo '  </form>';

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
