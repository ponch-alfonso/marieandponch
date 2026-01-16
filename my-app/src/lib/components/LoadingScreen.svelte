<script lang="ts">
	import { fade } from 'svelte/transition';

	let { show = $bindable(false) } = $props();
</script>

{#if show}
	<div
		class="fixed inset-0 z-50 flex items-center justify-center bg-[#5C4033]"
		transition:fade={{ duration: 400 }}
	>
		<div class="text-center">
			<!-- Elegant spinner -->
			<div class="mb-8 inline-block">
				<div class="spinner"></div>
			</div>
			
			<!-- Optional loading text -->
			<p class="text-[#F5E6D3] font-serif text-lg tracking-widest">Loading...</p>
		</div>
	</div>
{/if}

<style>
	.spinner {
		width: 60px;
		height: 60px;
		border: 3px solid rgba(245, 230, 211, 0.2);
		border-top-color: #F5E6D3;
		border-radius: 50%;
		animation: spin 1s linear infinite;
	}

	@keyframes spin {
		to {
			transform: rotate(360deg);
		}
	}
</style>
