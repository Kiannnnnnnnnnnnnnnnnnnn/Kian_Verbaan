<?php
include "includes/db.php";
// Haal alle producten uit de database
$producten = $pdo->query("SELECT * FROM producten")->fetchAll();
?>
<?php include "includes/header.php"; ?>

    <div class = "producten">
    <?php foreach ($producten as $product) { ?>
        <div class="item">
            <img src="images/<?php echo $product['afbeelding']; ?>" alt="<?php echo $product['naam']; ?>">
            <h3><?php echo $product['naam']; ?></h3>
            <p class="prijs">&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></p>
            <a href="detail.php?id=<?php echo $product['id']; ?>" class="knop">Bekijk</a>
        </div>
    </div>
    <?php } ?>
        </div>
    </div>
    <br>
    <br>
</body>

<footer>
    <div id="footer">&copy; <?php echo date("Y"); ?> Miku Winkel. All rights reserved.</div>

</footer>
</html>