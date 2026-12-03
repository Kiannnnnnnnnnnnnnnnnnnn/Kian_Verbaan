<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <title>Document</title>
    <?php include "includes/header.php"; ?>
</head>
<body>

<?php
$winkelnaam = "SneakerSpot";
$aantalSneakers = 6;
?>
<h1><?php echo $winkelnaam; ?></h1>
<p>We hebben <?php echo $aantalSneakers; ?> sneakers in de winkel.</p>

    <center>
        <h1>MIKU WINKEL</h1>
    </center>
    <br>
    <br>
    <br>

    <div id="header">
    <h1>Hatsune Miku</h1>
    <ul id="menu">
        <li><a href="">FAQ</a></li>
        <li><a href="#">Over ons</a></li>
        <li><a href="#">Contact</a></li>
    </ul>
    </div>
    <div class = "row">
    <?php foreach ($producten as $product) { ?>
        <div class="item">
            <img src="images/<?php echo $product['afbeelding']; ?>" alt="<?php echo $product['naam']; ?>">
            <h3><?php echo $product['naam']; ?></h3>
            <p class="prijs">&euro; <?php echo $product['prijs']; ?></p>
            <a href="detail.php?id=<?php echo $product['id']; ?>" class="knop">Bekijk</a>

        </div>
    <?php } ?>
        </div>
    </div>
    <br>
    <br>
    <br>
    <div class = "row2">
        <div class = "item">
            <a href= "miku_Maifu.php">
                <img class = "maifu" src="images/Miku_Shimian_Maifu.png" alt="Fjords">
            </a>
            <p>Hatsune Miku Shimian Maifu Figure</p>
            <div class = "Price">
                <p>Price: € 209,99</p>
            </div>
        </div>
        <div class = "item">
            <a href= "miku_sym_5th.php">
                <img class = "symphony5th" src="images/Miku_symphony_5th_anniversary.png" alt="Fjords">
            </a>
            <p>Hatsune Miku Symphony 5th Anniversary Figure</p>
            <div class = "Price">
                <p>Price: € 199,99</p>
            </div>
        </div>
        <div class = "item">
            <a href= "miku_sym_10th.php">
                <img class = "symphony10th" src="images/Miku_symphony_10th_anniversary.png" alt="Fjords">
            </a>
            <p>Hatsune Miku Symphony 10th Anniversary Figure</p>
            <div class = "Price">
                <p>Price: € 309,99</p>
            </div>
        </div> 
    </div>
    <br>
</body>

<footer>
    <div id="footer">&copy; <?php echo date("Y"); ?> Miku Winkel. All rights reserved.</div>
</footer>
</html>