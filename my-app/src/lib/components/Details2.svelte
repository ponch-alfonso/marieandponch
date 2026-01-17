<svelte:head>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
	<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400&family=EB+Garamond:ital,wght@0,400;1,400&display=swap" rel="stylesheet">
</svelte:head>

<div class="w-full flex items-center justify-center text-center overflow-y-auto py-8 px-4">
	<div class="w-full max-w-4xl">
		<div class="pb-2">
			<p class="title">
				The nuptials of
      </p>
			<p class="header">
				alfonso-delos reyes
      </p>
		</div>
		<div class="pb-2">
			<p class="section-header">
				With the blessing of our parents,
			</p>
      <div class="flex gap-8 justify-center keep-columns">
        <div class="text-right w-64">
          <p class="normal-text">Parents of the Groom</p>
          <p class="normal-text">Dr. Alejandro B. Alfonso</p>
          <p class="normal-text">Mrs. Teresita C. Alfonso</p>
        </div>
        <div class="text-left w-64">
          <p class="normal-text">Parents of the Bride</p>
          <p class="normal-text">Mr. Mario I. Delos Reyes</p>
          <p class="normal-text">Mrs. Erlinda B. Delos Reyes</p>
        </div>
      </div>
		</div>

		<div class="pb-2">
			<p class="section-header">
				To stand as witnesses as we exchange our vows
      </p>
			<p class="section-sub-header">
				principal sponsors
      </p>
			<div class="flex gap-8 justify-center keep-columns">
				<div class="text-right w-64">
					<p class="normal-text">Mr. Arturo Gomez</p>
					<p class="normal-text">Engr. Manuel Mauricio</p>
					<p class="normal-text">Mr. Romy Garrovillas</p>
					<p class="normal-text">Mr. Herminio Bermas</p>
				</div>
				<div class="text-left w-64">
					<p class="normal-text">Dra. Annalyn Dela Cruz-Gomez</p>
					<p class="normal-text">Engr. Thelma Mauricio</p>
					<p class="normal-text">Ms. Beth Navarro</p>
					<p class="normal-text">Mrs. Jane Bermas</p>
					<p class="normal-text">Mrs. Charlene Lachica-Suarez</p>
				</div>
			</div>
		</div>

		<div class="pb-4">
			<p class="section-header">To assist us with our needs</p>
			<div class="flex gap-8 justify-center keep-columns">
				<div class="text-right w-64">
					<p class="section-sub-header">BEST MAN</p>
					<p class="normal-text">Mr. Alexis Leandro Alfonso</p>
				</div>
				<div class="text-left w-64">
					<p class="section-sub-header">MAID OF HONOR</p>
					<p class="normal-text">Ms. Charmaine Delos Reyes</p>
				</div>
			</div>
		</div>

		<div class="pb-4">
			<p class="section-sub-header">secondary sponsors</p>
			<div class="pb-2">
				<p class="section-sub-header">Candle Sponsors</p>
				<p class="normal-text">Dr. Alexander Carlo Alfonso</p>
				<p class="normal-text">Ms. Joanna Mae Delos Reyes</p>
			</div>
			<div class="pb-2">
				<p class="section-sub-header">Veil Sponsors</p>
				<p class="normal-text">Mr. Kerby Catapusan</p>
				<p class="normal-text">Atty. Maydelene Delos Reyes</p>
			</div>
			<div class="pb-2">
				<p class="section-sub-header">Cord Sponsors</p>
				<p class="normal-text">Engr. Anghelo Mauricio</p>
				<p class="normal-text">Ms. Marison Kyle Delos Reyes</p>
			</div>
		</div>
	</div>
</div>

<style>
	.title {
		font-family: 'Boheme Floral', cursive;
		font-size: clamp(2.5rem, 5vw, 5.74rem);
		color: #ffffff;
	}

	.header {
		font-family: 'Playfair Display', serif;
		font-size: clamp(1.5rem, 3vw, 3.78rem);
		color: #ffffff;
		text-transform: uppercase;
		margin-top: clamp(-1.5rem, -2vw, -3rem);
	}

	.section-header {
		font-family: 'EB Garamond', serif;
		font-size: clamp(1rem, 1.2vw, 1.30rem);
		font-style: italic;
		font-weight: 100;
		color: #ffffff;
		letter-spacing: 0.1em;
	}

	.section-sub-header {
		font-family: 'EB Garamond', serif;
		font-size: clamp(0.9rem, 1.1vw, 1.2rem);
		text-transform: uppercase;
		color: #ffffff;
	}

	.normal-text {
		font-family: 'EB Garamond', serif;
		font-size: clamp(0.85rem, 1vw, 1rem);
		color: #ffffff;
	}
	
	@media (max-width: 768px) {
		.flex.gap-8:not(.keep-columns) {
			flex-direction: column;
			gap: 1rem;
		}
		
		.flex.gap-8.keep-columns {
			gap: 1rem;
		}
		
		.keep-columns .w-64 {
			width: 50%;
		}
		
		.keep-columns .text-right {
			text-align: right;
		}
		
		.keep-columns .text-left {
			text-align: left;
		}
		
		.w-64 {
			width: 100%;
		}
		
		.text-right, .text-left {
			text-align: center;
		}
	}
</style>