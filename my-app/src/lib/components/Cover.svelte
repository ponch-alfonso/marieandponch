<script lang="ts">
	import { getContext, onMount } from 'svelte';
	import { fly } from 'svelte/transition';
	
	const loadingContext = getContext<{ value: boolean }>('loadingComplete');
	let visible = $state(false);
	
	// Watch for loading complete
	$effect(() => {
		if (loadingContext?.value) {
			visible = true;
		}
	});
</script>

<div class="h-full w-full flex items-center justify-center cover-container overflow-y-auto py-8">
	<div class="text-center">
		{#if visible}
			<p 
				class="text-white name-float" 
				style="font-size: 7.75rem; font-family: 'Le Jour Script', cursive; transform: rotate(-9deg);"
				in:fly={{ y: 30, duration: 1000, delay: 0 }}
			>
				Marie
			</p>
			<p 
				class="text-white" 
				style="font-size: 1.9rem; font-family: 'La Luxe Serif', serif;"
				in:fly={{ y: 30, duration: 1000, delay: 400 }}
			>
				AND
			</p>
			<p 
				class="text-white name-float" 
				style="font-size: 7.75rem; font-family: 'Le Jour Script', cursive; transform: rotate(-9deg);"
				in:fly={{ y: 30, duration: 1000, delay: 800 }}
			>
				Ponch
			</p>
			<p 
				class="text-white" 
				style="font-size: 1.45rem; font-family: 'La Luxe Serif', serif;"
				in:fly={{ y: 30, duration: 1000, delay: 1200 }}
			>
				13 MARCH 2026
			</p>
		{/if}
	</div>
</div>

<style>
	.cover-container {
		background-image: url('/images/flower.png');
		background-size: contain;
		background-position: center;
		background-repeat: no-repeat;
	}

	.name-float {
		animation: float 3s ease-in-out infinite;
	}

	@keyframes float {
		0%, 100% {
			transform: rotate(-9deg) translateY(0px);
		}
		50% {
			transform: rotate(-9deg) translateY(-8px);
		}
	}
</style>
