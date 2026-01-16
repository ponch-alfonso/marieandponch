<script lang="ts">
	interface Props {
		title: string;
		header: string;
		subHeader: string;
    image: string;
		location: string; // Full address or place name for Waze
		googleMapsUrl?: string; // Optional: Direct Google Maps URL, otherwise generated from location
	}

	let { title, header, subHeader, image, location, googleMapsUrl }: Props = $props();

	// Use provided Google Maps URL or generate one from location
	const mapsUrl = $derived(googleMapsUrl || `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(location)}`);
	
	// Generate Waze URL
	const wazeUrl = $derived(`https://waze.com/ul?q=${encodeURIComponent(location)}`);
</script>

<svelte:head>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
	<link href="https://fonts.googleapis.com/css2?family=EB+Garamond&display=swap" rel="stylesheet">
</svelte:head>

<div class="h-full w-full flex items-center justify-center">
	<div class="text-center">
		<p class="location-title">{title}</p>

		<img src={image} alt={title} class="location-image" />

		<p class="location-header">{header}</p>
		<p class="location-subheader">{subHeader}</p>

		<div class="flex gap-4 justify-center mt-8">
			<a href={mapsUrl} target="_blank" rel="noopener noreferrer" class="map-button">
			<img src="/icons/google-map-icon.svg" alt="Google Maps" width="32" height="32" />
			</a>

			<a href={wazeUrl} target="_blank" rel="noopener noreferrer" class="map-button">
			<img src="/icons/waze-icon.svg" alt="Waze" width="32" height="32" />
			</a>
		</div>
	</div>
</div>

<style>
	.location-title {
		font-family: 'Le Jour Script', cursive;
		font-size: 4.3rem;
		color: #6e2d1a;
	}

	.location-image {
		width: 300px;
		height: 200px;
		object-fit: cover;
		border-radius: 0.5rem;
		margin: 1.5rem auto;
		display: block;
	}

	.location-header {
		font-family: 'EB Garamond', serif;
		font-size: 1.2rem;
		color: #6e2d1a;
		text-transform: uppercase;
		letter-spacing: 0.2rem;
	}

	.location-subheader {
		font-family: 'EB Garamond', serif;
		font-size: 1.2rem;
		color: #6e2d1a;
	}

	.map-button {
		display: flex;
		align-items: center;
		gap: 0.5rem;
		padding: 0.75rem 1.5rem;
		background-color: #9a7163;
		color: white;
		border-radius: 0.5rem;
		text-decoration: none;
		transition: background-color 0.3s;
	}

	.map-button:hover {
		background-color: #58291c;
	}
</style>
