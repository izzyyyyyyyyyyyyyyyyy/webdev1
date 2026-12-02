<?php
include "includes/db.php";
// Het id uit de link: detail.php?id=2 geeft 2
$id = $_GET['id'] ?? 0;
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();
?>
<?php include "includes/header.php"; ?>
<div class="detail">
    <img src="images/<?php echo$product['afbeelding']; ?>" alt="<?php echo$product['naam']; ?>">
    <div class="info">
        <h2><?php echo $product['naam']; ?></h2>
        <p class="prijs">&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></p>
        <p><?php echo $product['omschrijving']; ?></p>
        <a href="bestellen.php?id=<?php echo$product['id']; ?>" class="knop">Bestellen</a>
    </div>
</div>
<?php include "includes/footer.php"; ?>