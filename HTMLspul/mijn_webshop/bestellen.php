
<?php
include "includes/db.php";

// Welk product wordt besteld?
$id = $_GET['id'] ?? 0;

$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();

if (!$product) {
    die("Product niet gevonden.");
}

$error = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $naam = trim($_POST['naam'] ?? '');
    $adres = trim($_POST['adres'] ?? '');
    $postcode = trim($_POST['postcode'] ?? '');
    $woonplaats = trim($_POST['woonplaats'] ?? '');

    if ($naam && $adres && $postcode && $woonplaats) {

        $stmt = $pdo->prepare("
            INSERT INTO bestellingen
            (product_id, naam, adres, postcode, woonplaats)
            VALUES (?, ?, ?, ?, ?)
        ");

        $stmt->execute([
            $id,
            $naam,
            $adres,
            $postcode,
            $woonplaats
        ]);

        echo "Je bestelling is succesvol geplaatst!";
        exit;

    } else {
        $error = "Vul alle velden in.";
    }
}
?>

<?php include "includes/header.php"; ?>

<h2>Bestellen: <?php echo htmlspecialchars($product['naam']); ?></h2>

<?php if ($error): ?>
    <p style="color: red;">
        <?php echo htmlspecialchars($error); ?>
    </p>
<?php endif; ?>

<form action="bedankt.php" method="post" class="formulier">

    <label>Naam:</label><br>
    <input type="text" name="naam" required><br><br>

    <label>Adres:</label><br>
    <input type="text" name="adres" placeholder="Straat en huisnummer" required><br><br>

    <label>Postcode:</label><br>
    <input type="text" name="postcode" required><br><br>

    <label>Woonplaats:</label><br>
    <input type="text" name="woonplaats" required><br><br>

    <button type="submit">Bestelling plaatsen</button>

</form>
