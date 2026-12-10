<?php
include "includes/db.php";

// Gegevens uit het formulier
$voornaam = htmlspecialchars($_POST['voornaam'] ?? '');
$aantal = (int) ($_POST['aantal'] ?? 1); // (int) maakt er altijd een heel getal van

// Zoek het bestelde product op in de database
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$_POST['product_id'] ?? 0]);
$product = $stmt->fetch();
?>
<?php include "includes/header.php"; ?>

<h2>Bedankt, <?php echo $voornaam; ?>!</h2>
<p>Je bestelling van de <strong><?php echo $product['naam']; ?></strong> is ontvangen.</p>

<?php include "includes/footer.php"; ?>