<?php
$topics = [
	[
		"title" => "Planets",
		"description" => "The eight worlds of our solar system.",
		"img" => "assets/images/planets.jpg"
	],
	[
		"title" => "Moons",
		"description" => "Natural satellites, from Luna to Europa.",
		"img" => "assets/images/moons.jpg"
	],
	[
		"title" => "Stars",
		"description" => "How they form, shine and fade.",
		"img" => "assets/images/stars.jpg"
	],
	[
		"title" => "Galaxies",
		"description" => "Billions of stars bound by gravity.",
		"img" => "assets/images/galaxies.jpg"
	],
	[
		"title" => "Black Holes",
		"description" => "Where gravity is so strong light can't escape.",
		"img" => "assets/images/black-holes.jpg"
	],
	[
		"title" => "Comets and Asteroids",
		"description" => "Icy and rocky leftovers from the early solar system.",
		"img" => "assets/images/comets.jpg"
	]
];
?>
<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Explore | Orbit</title>
	<link rel="stylesheet" href="style.css">
</head>
<body>
	<header class="site-header">
		<nav class="navbar container">
			<div class="brand">
				<a href="index.php#hero" class="logo"><img src="assets/images/logo.svg" alt="Orbit logo">Orbit</a>
			</div>
			<ul class="nav-links">
				<li><a href="index.php#hero">Launchpad</a></li>
				<li><a href="index.php#courses">Missions</a></li>
				<li><a href="explore.php">Explore</a></li>
				<li><a href="index.php#video">Watch</a></li>
			</ul>
			<a href="login.html" class="btn">Board Ship</a>
		</nav>
	</header>
	<main class="content page-top">
		<section class="container" id="explore">
			<div class="explore-text">
				<h2>Explore the Universe</h2>
				<p>Planets, moons, stars, galaxies and more. Pick a topic to start exploring.</p>
			</div>
			<div class="topic-grid">
				<?php
				foreach ($topics as $topic) {
					echo '
						<a href="#" class="topic">
							<img src="' . $topic["img"] . '" alt="">
							<h3>' . $topic["title"] . '</h3>
							<p>' . $topic["description"] . '</p>
						</a>
					';
				}
				?>
			</div>
		</section>
	</main>
	<footer class="site-footer">
		<div class="container footer-text">
			<section class="footer-brand">
				<a href="index.php#hero" class="footer-logo">Orbit</a>
				<p>Free space learning, all in one orbit</p>
			</section>
			<nav class="footer-nav" aria-label="Navigate">
				<h3>Navigate</h3>
				<ul>
					<li><a href="index.php#hero">Launchpad</a></li>
					<li><a href="index.php#courses">Missions</a></li>
					<li><a href="explore.php">Explore</a></li>
				</ul>
			</nav>
			<nav class="footer-nav" aria-label="Ground control">
				<h3>Ground control</h3>
				<ul>
					<li><a href="#help">Help centre</a></li>
					<li><a href="#faq">FAQ</a></li>
					<li><a href="#feedback">Send feedback</a></li>
				</ul>
			</nav>
			<section class="footer-contact">
				<h3>Signal us</h3>
				<address>
					<a href="mailto:info@orbit.edu.np">info@orbit.edu.np</a>
					<p>Mon to Fri, 9am to 5pm</p>
				</address>
			</section>
		</div>
	</footer>
</body>
</html>