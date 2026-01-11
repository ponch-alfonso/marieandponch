<script lang="ts">
	const images = [
		{ src: '/invite-assets/cover.jpeg', alt: 'Cover', bg: '#58291c' },
		{ src: '/invite-assets/details-1.jpeg', alt: 'Details 1', bg: '#f6eadc' },
		{ src: '/invite-assets/details-2.jpeg', alt: 'Details 2', bg: '#9a7163' },
		{ src: '/invite-assets/timeline.jpeg', alt: 'Timeline', bg: '#9a7163' },
		{ src: '/invite-assets/attire.jpeg', alt: 'Attire', bg: '#f6eadc' },
		{ src: '/invite-assets/location.jpeg', alt: 'Location', bg: '#ebdbce' },
		{ src: '/invite-assets/rsvp.jpeg', alt: 'RSVP', bg: '#58291c' }
	];
</script>

<div class="h-screen snap-y snap-mandatory overflow-y-scroll">
	{#each images as image}
		<div class="h-screen snap-start flex items-center justify-center" style="background-color: {image.bg}">
			<img 
				src={image.src} 
				alt={image.alt}
				class="max-h-full max-w-full object-contain"
			/>
		</div>
	{/each}
</div>

<style>
	/* Smooth snap scrolling with a slight delay */
	.snap-y {
		scroll-behavior: smooth;
	}
</style>
