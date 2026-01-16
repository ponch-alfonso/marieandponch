<script lang="ts">
	import { page } from '$app/stores';
	import Cover from '$lib/components/Cover.svelte';
	import Details1 from '$lib/components/Details1.svelte';
	import Details2 from '$lib/components/Details2.svelte';
	import Timeline from '$lib/components/Timeline.svelte';
	import Attire from '$lib/components/Attire.svelte';
	import CeremonyLocation from '$lib/components/CeremonyLocation.svelte';
	import ReceptionLocation from '$lib/components/ReceptionLocation.svelte';
	import Rsvp from '$lib/components/Rsvp.svelte';
	import { colors } from '$lib/colors';

	const sections = [
		{ component: Cover, bg: colors.dark_brown, isRsvp: false },
		{ component: Details1, bg: colors.light_orange, isRsvp: false },
		{ component: Details2, bg: colors.medium_brown, isRsvp: false },
		{ component: Timeline, bg: colors.medium_brown, isRsvp: false },
		{ component: Attire, bg: colors.light_orange, isRsvp: false },
		{ component: CeremonyLocation, bg: colors.pale_beige, isRsvp: false },
		{ component: ReceptionLocation, bg: colors.pale_beige, isRsvp: false },
		{ component: Rsvp, bg: colors.dark_brown, isRsvp: true }
	];

	// Get guest identifier from 'for' parameter
	const guestId = $derived($page.url.searchParams.get('for') || undefined);

	let activeSection = $state(0);
	let scrollContainer: HTMLDivElement;

	function handleScroll() {
		if (!scrollContainer) return;
		const scrollTop = scrollContainer.scrollTop;
		const sectionHeight = scrollContainer.clientHeight;
		const newActive = Math.round(scrollTop / sectionHeight);
		activeSection = Math.min(Math.max(0, newActive), sections.length - 1);
	}

	function scrollToSection(index: number) {
		if (!scrollContainer) return;
		const sectionHeight = scrollContainer.clientHeight;
		scrollContainer.scrollTo({
			top: index * sectionHeight,
			behavior: 'smooth'
		});
	}
</script>

<div class="h-screen snap-y snap-mandatory overflow-y-scroll" bind:this={scrollContainer} onscroll={handleScroll}>
	{#each sections as section}
		<div class="h-screen snap-start flex items-center justify-center overflow-hidden" style="background-color: {section.bg}">
			{#if section.isRsvp}
				<section.component {guestId} />
			{:else}
				<section.component />
			{/if}
		</div>
	{/each}
</div>

{#if activeSection > 0}
	<nav class="navigation-dots">
		{#each sections as _, index}
			<button
				class="dot"
				class:active={activeSection === index}
				onclick={() => scrollToSection(index)}
				aria-label="Go to section {index + 1}"
			></button>
		{/each}
	</nav>
{/if}

<style>
	/* Smooth snap scrolling with a slight delay */
	.snap-y {
		scroll-behavior: smooth;
	}

	.navigation-dots {
		position: fixed;
		right: 2rem;
		top: 50%;
		transform: translateY(-50%);
		display: flex;
		flex-direction: column;
		gap: 1rem;
		z-index: 1000;
	}

	.dot {
		width: 12px;
		height: 12px;
		border-radius: 50%;
		background-color: rgba(255, 255, 255, 0.4);
		cursor: pointer;
		transition: all 0.3s ease;
		padding: 0;
	}

	.dot:hover {
		background-color: rgba(255, 255, 255, 0.7);
		transform: scale(1.2);
	}

	.dot.active {
		background-color: #ffffff;
		border-color: #ffffff;
		transform: scale(1.3);
	}

	@media (max-width: 768px) {
		.navigation-dots {
			right: 1rem;
		}

		.dot {
			width: 10px;
			height: 10px;
		}
	}
</style>
