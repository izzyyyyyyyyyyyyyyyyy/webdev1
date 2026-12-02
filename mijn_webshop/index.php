<?php
include "includes/db.php";
// Haal alle producten uit de database
$producten = $pdo->query("SELECT * FROM producten")->fetchAll();
?>
<?php include "includes/header.php"; ?>

<!-- //producten -->
    <div class="products">
         <?php foreach ($producten as $product) { ?>
            <div class="product">
                <img src="images/<?php echo $product['afbeelding']; ?>" alt="<?php echo $product['naam']; ?>" width="200px" height="350px">
                <h1><?php echo $product['naam']; ?></h1>
                <p class="prijs">&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></p>
                <a href="detail.php?id=<?php echo $product['id']; ?>" class="knop">Bekijk</a>
            </div>
        <?php } ?>
    </div>
<?php include "includes/footer.php"; ?>