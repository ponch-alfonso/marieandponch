<div class="h-screen snap-y snap-mandatory overflow-y-scroll">
	{#each images as image}
		<div class="h-screen snap-start flex items-center justify-center">
			<img 
				src={image.src} 
				alt={image.alt}
				class="max-h-full max-w-full object-contain"
			/>
		</div>
	{/each}
</div>

<script lang="ts">
	const images = [
		{ src: '/invite-assets/cover.jpeg', alt: 'Cover' },
		{ src: '/invite-assets/details-1.jpeg', alt: 'Details 1' },
		{ src: '/invite-assets/details-2.jpeg', alt: 'Details 2' },
		{ src: '/invite-assets/timeline.jpeg', alt: 'Timeline' },
		{ src: '/invite-assets/attire.jpeg', alt: 'Attire' },
		{ src: '/invite-assets/location.jpeg', alt: 'Location' },
		{ src: '/invite-assets/rsvp.jpeg', alt: 'RSVP' }
	];
</script>

<style>
	/* Smooth snap scrolling with a slight delay */
	.snap-y {
		scroll-behavior: smooth;
	}
</style>
