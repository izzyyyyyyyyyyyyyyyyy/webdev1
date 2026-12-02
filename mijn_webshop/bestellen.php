<?php
include "includes/db.php";
// Welk product wordt besteld? bestellen.php?id=1
$id = $_GET['id'] ?? 0;
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();
?>
<?php include "includes/header.php"; ?>
<h2>Bestellen: <?php echo $product['naam']; ?></h2>
<form action="bedankt.php" method="post" class="formulier">
    <label for="fname">First name:</label><br>
    <input type="text" id="fname" name="fname"><br>
    <label for="lname">Last name:</label><br>
    <input type="text" id="lname" name="lname">
    <label
</form>
<input type="hidden" name="product_id" value="<?php echo$product['id']; ?>">
<?php include "includes/footer.php"; ?>