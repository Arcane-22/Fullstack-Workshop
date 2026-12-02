
<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Orbit</title>
	<link rel="stylesheet" href="style.css">
</head>
<body>
	<header class="site-header">
		<nav class="navbar container">
			<div class="brand">
				<a href="#hero" class="logo"><img src="assets/images/logo.svg" alt="Orbit logo">Orbit</a>
			</div>
			<ul class="nav-links">
				<li><a href="#hero">Launchpad</a></li>
				<li><a href="#courses">Missions</a></li>
				<li><a href="explore.php">Explore</a></li>
				<li><a href="#video">Watch</a></li>
			</ul>
			<a href="login.html" class="btn">Board Ship</a>
		</nav>
	</header>
	<main class="content">
		<section class="hero " id="hero">
			<img src="assets/images/hero.png" alt="Earth seen from space at night, with city lights glowing along the curved horizon">
			<div class="hero-inner container">
				<div class="hero-text">
					<h1>Learning mission control</h1>
					<p>Every course, tutorial and study guide you need, mapped
					out like a flight plan so you always know your next move.
					</p>
					<a href="#courses" class="btn">Launch</a>
				</div>
			</div>
		</section>
		<?php
		require_once 'functions.php';
		
		$courses = [
			[
				"id" => 1,
				"title" => "Solar System 101",
				"description" => "Tour the sun, eight planets and their moons.",
				"img" => "assets/images/solar-system.jpg",
				"alt" => "The sun and eight planets orbiting it",
				"btnText" => "Start here",
				"category" => ["level" => "Beginner", "length" => "4 weeks"]
			],
			[
				"id" => 2,
				"title" => "Rockets and Spaceflight",
				"description" => "From launch to orbit, how we leave Earth.",
				"img" => "assets/images/rocket.jpg",
				"alt" => "A space shuttle on the launch pad",
				"btnText" => "Open",
				"category" => ["level" => "Intermediate", "length" => "3 weeks"]
			],
			[
				"id" => 3,
				"title" => "Stars and Galaxies",
				"description" => "How stars are born, live and die.",
				"img" => "assets/images/galaxy.jpg",
				"alt" => "The Milky Way glowing across a starry sky",
				"btnText" => "Open",
				"category" => ["level" => "Intermediate", "length" => "5 weeks"]
			],
			[
				"id" => 4,
				"title" => "Stargazing Basics",
				"description" => "Find planets and constellations by eye.",
				"img" => "assets/images/gazing.jpg",
				"alt" => "A constellation outlined against the night sky",
				"btnText" => "Open",
				"category" => ["level" => "Beginner", "length" => "2 weeks"]
			]
		];

		$beginnerCourses = getCoursesByLevel($courses, "Beginner");
		$courseSummaries = getCourseSummaries($courses);
		$totalWeeks = getTotalWeeks($courses);
		?>

		<section class="courses container" id="courses">
			<h2>Choose your mission</h2>
			<div class="card-list">
				<?php
				foreach ($courses as $course) {
					echo '
						<article class="card">
							<img src="' . $course["img"] . '" alt="' . $course["alt"] . '">
							<div class="card-text">
								<h3>' . $course["title"] . '</h3>
								<p>' . $course["description"] . '</p>
								<button class="btn">' . $course["btnText"] . '</button>
							</div>
						</article>
					';
				}
				?>
			</div>
		</section>

		<section class="container" id="beginner">
			<h2>Beginner missions</h2>

			<div class="card-list">
				<?php
				foreach ($beginnerCourses as $course) {
					echo '
						<article class="card">
							<img src="' . $course["img"] . '" alt="' . $course["alt"] . '">
							<div class="card-text">
								<h3>' . $course["title"] . '</h3>
								<p>' . $course["description"] . '</p>
								<button class="btn">' . $course["btnText"] . '</button>
							</div>
						</article>
					';
				}
				?>
			</div>

			<div class="panel glance">
				<h3>Course at a glance</h3>
				<ul class="glance-list">
					<?php
					foreach ($courseSummaries as $summary) {
						echo '<li>' . $summary . '</li>';
					}
					?>
				</ul>
				<p class="total-stat">Total flight time: <strong><?php echo formatDuration($totalWeeks); ?></strong></p>
			</div>
		</section>
		<section class="container" id="video">
			<div class="deck-layout">

				<div class="deck-main">
					<h2>Flight deck: today's briefing</h2>

					<article class="panel">
						<figure>
						<video controls poster="assets/images/poster.jpg">
						    <source src="assets/video/launch.mp4" type="video/mp4">
						    Your browser does not support HTML video.
						</video>
							<figcaption>Rockets and Spaceflight, lesson 1</figcaption>
						</figure>

						<h3>How rockets reach orbit</h3>
						<p>A short introduction to gravity, thrust and how rockets reach orbit.</p>
					</article>
				</div>

				<aside class="deck-side">
					<div class="panel">
						<h3>Cosmic Corner</h3>
						<figure>
							<img src="assets/images/audio.jpg" alt="A deep field view of distant galaxies glowing in golden and blue light across the universe">
							<figcaption>A glimpse into the distant universe, where ancient light reveals the cosmos as it once was.</figcaption>
						</figure>
						<audio controls>
						    <source src="assets/audio/audio.mp3" type="audio/mpeg">
						    Your browser does not support HTML audio.
						</audio>
					</div>

					<div class="panel">
						<h3>Announcements</h3>
						<ul class="announcements">
							<li><strong>Dec 13-14</strong><span>Geminid meteor shower peaks</span></li>
							<li><strong>Dec 21</strong><span>December solstice, the shortest day in the north</span></li>
							<li><strong>Dec 21-22</strong><span>Ursid meteor shower peaks</span></li>
							<li><strong>New</strong><span>Lesson: Staying in orbit</span></li>
						</ul>
					</div>
				</aside>

			</div>
		</section>
	</main>
	<footer class="site-footer">
		<div class="container footer-text">
			<section class="footer-brand">
				<a href="#hero" class="footer-logo">Orbit</a>
				<p>Free space learning, all in one orbit</p>
			</section>
	        <nav class="footer-nav" aria-label="Navigate">
	            <h3>Navigate</h3>
	            <ul>
	                <li><a href="#hero">Launchpad</a></li>
	                <li><a href="#courses">Missions</a></li>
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
	                <a href="mailto:info@orbit.edu.np">
	                    info@orbit.edu.np
	                </a>
	                <p>Mon to Fri, 9am to 5pm</p>
	            </address>
	        </section>
		</div>
	</footer>
</body>
</html>