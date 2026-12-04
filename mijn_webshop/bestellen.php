<?php
include "includes/db.php";

$id = (int) ($_GET['id'] ?? 0);
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();

if (!$product) {
    die("Product niet gevonden.");
}
?>
<?php include "includes/header.php"; ?>
<div class="bestel">
    <h2>Bestellen: <?php echo htmlspecialchars($product['naam']); ?></h2>
    <img src="images/<?php echo $product['afbeelding']; ?>" alt="<?php echo $product['naam']; ?>" width="200px" height="350px">
<form action="bedankt.php" method="post" class="formulier">
    <input type="hidden" name="product_id" value="<?php echo (int) $product['id']; ?>">
    <div class="row1">
        <label for="voornaam">Voornaam:</label><br>
        <input required type="text" id="voornaam" name="voornaam"><br>

        <label for="achternaam">Achternaam:</label><br>
        <input required type="text" id="achternaam" name="achternaam"><br>

    </div>
    <div class="row2">
        <label for="email">Email:</label><br>
        <input required type="email" id="email" name="email"><br>

        <label for="aantal">Aantal:</label><br>
        <input required type="number" id="aantal" name="aantal" min="1" max="100"><br>
    </div>
    <input type="submit" value="bestelling plaatsen" class="knop">
</form>
</div>
<?php include "includes/footer.php"; ?>