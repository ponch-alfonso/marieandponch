<script lang="ts">
	import { onMount, setContext } from 'svelte';
	import './layout.css';
	import favicon from '$lib/assets/favicon.svg';
	import LoadingScreen from '$lib/components/LoadingScreen.svelte';

	let { children } = $props();
	let loading = $state(true);
	let loadingComplete = $state(false);
	let minLoadTime = 1500; // Minimum display time in ms

	// Share loading complete state with child components
	setContext('loadingComplete', {
		get value() { return loadingComplete; }
	});

	onMount(() => {
		const startTime = Date.now();

		// Critical resources to preload
		const fonts = [
			new FontFace('Le Jour Script', "url('/fonts/Le%20Jour%20Script%20Personal%20Use%20Only.otf')"),
			new FontFace('La Luxe Serif', "url('/fonts/LaLuxes-regular.otf')"),
			new FontFace('Boheme Floral', "url('/fonts/Boheme%20Floral.ttf')")
		];

		const images = [
			'/images/flower.png',
			'/images/flower_red.png',
			'/images/barong.png',
			'/images/filipiniana.png',
			'/images/timeline_ceremony.png',
			'/images/timeline_cocktail.png',
			'/images/timeline_reception.png',
			'/images/timeline_after_party.png',
			'/images/logo_cream.png',
			'/images/logo_red.png'
		];

		// Load fonts
		const fontPromises = fonts.map((font) =>
			font.load().then((loadedFont) => {
				document.fonts.add(loadedFont);
				return loadedFont;
			})
		);

		// Preload images
		const imagePromises = images.map(
			(src) =>
				new Promise((resolve, reject) => {
					const img = new Image();
					img.onload = resolve;
					img.onerror = resolve; // Resolve even on error to prevent blocking
					img.src = src;
				})
		);

		// Wait for all resources AND font rendering
		Promise.all([...fontPromises, ...imagePromises, document.fonts.ready])
			.then(() => {
				const elapsed = Date.now() - startTime;
				const remaining = Math.max(0, minLoadTime - elapsed);

				// Ensure minimum display time for smooth UX
				setTimeout(() => {
					loading = false;
					// Small delay to ensure loading screen fade completes
					setTimeout(() => {
						loadingComplete = true;
					}, 300);
				}, remaining);
			})
			.catch((error) => {
				console.error('Error loading resources:', error);
				// Hide loading screen even on error after timeout
				setTimeout(() => {
					loading = false;
				}, Math.max(0, minLoadTime - (Date.now() - startTime)));
			});

		// Fallback timeout (10 seconds)
		setTimeout(() => {
			if (loading) {
				console.warn('Loading screen timeout reached');
				loading = false;
			}
		}, 10000);
	});
</script>

<svelte:head><link rel="icon" href={favicon} /></svelte:head>

<LoadingScreen bind:show={loading} />

{@render children()}
