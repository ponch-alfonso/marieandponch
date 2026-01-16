<script lang=ts>
	import TimelineItem from "./TimelineItem.svelte";
	import { fade, fly } from 'svelte/transition';
	
	let visible = $state(false);
	let container: HTMLDivElement;
	
	$effect(() => {
		if (!container) return;
		
		const observer = new IntersectionObserver(
			(entries) => {
				entries.forEach(entry => {
					if (entry.isIntersecting && !visible) {
						visible = true;
					}
				});
			},
			{ threshold: 0.2 }
		);
		
		observer.observe(container);
		
		return () => observer.disconnect();
	});
</script>
<svelte:head>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
	<link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400;1,400&display=swap" rel="stylesheet">
</svelte:head>

<div class="w-full flex items-center justify-center overflow-y-auto py-8" bind:this={container}>
	<div class="text-center w-full">
		{#if visible}
			<p class="title" in:fly={{ y: 30, duration: 800, delay: 0 }}>
				Wedding
			</p>
			<p class="header" in:fly={{ y: 30, duration: 800, delay: 200 }}>
				Timeline
			</p>

			<div class="timeline-container" in:fade={{ duration: 600, delay: 400 }}>
				<div class="timeline-line"></div>
				<div in:fly={{ x: -50, duration: 800, delay: 800 }}>
					<TimelineItem image="/images/timeline_ceremony.png" label="Ceremony" position="left" />
				</div>
				<div in:fly={{ x: 50, duration: 800, delay: 1000 }}>
					<TimelineItem image="/images/timeline_cocktail.png" label="Cocktail Hour" position="right" />
				</div>
				<div in:fly={{ x: -50, duration: 800, delay: 1200 }}>
					<TimelineItem image="/images/timeline_reception.png" label="Reception" position="left" />
				</div>
				<div in:fly={{ x: 50, duration: 800, delay: 1400 }}>
					<TimelineItem image="/images/timeline_after_party.png" label="After Party" position="right" />
				</div>
			</div>

			<p class="sub-header" in:fly={{ y: 20, duration: 800, delay: 1600 }}>
				Cocktail hour starts at 4:00PM and dinner will follow at 6:00PM.
			</p>
		{/if}
  </div>
</div>

<style>
	.timeline-container {
		position: relative;
		max-width: 800px;
		margin: 1rem auto;
		padding: 0 1rem;
	}

	.timeline-line {
		position: absolute;
		left: 50%;
		top: 0;
		bottom: 0;
		width: 2px;
		background-color: #ffffff;
		transform: translateX(-50%);
		z-index: 1;
		animation: drawLine 1.5s ease-out 0.6s forwards;
		transform-origin: top;
		scale: 1 0;
	}

	@keyframes drawLine {
		to {
			scale: 1 1;
		}
	}

	.title {
		font-family: 'Le Jour Script', cursive;
		font-size: clamp(3.5rem, 5vw, 5.05rem);
		color: #ffffff;
	}

	.header {
		font-family: 'EB Garamond', serif;
		font-size: clamp(1.2rem, 2vw, 1.71rem);
		color: #ffffff;
		text-transform: uppercase;
		margin-top: -1.0rem;
	}

	.sub-header {
		font-family: 'EB Garamond', serif;
		font-size: clamp(1rem, 1.5vw, 1.72rem);
		font-style: italic;
		color: #ffffff;
		padding: 0 1rem;
	}
</style>
