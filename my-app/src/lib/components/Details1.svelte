<script lang="ts">
	import { colors } from '$lib/colors';
</script>

<svelte:head>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
	<link href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@400&display=swap" rel="stylesheet">
</svelte:head>

<div class="h-full w-full flex items-center justify-center overflow-y-auto py-8">
	<div class="text-center max-w-4xl mx-auto px-4">
    <div class="pb-6 names-section">
      <p style="font-size: 6.5rem; color: {colors.wine_brown}; font-family: 'Le Jour Script', cursive; transform: rotate(-9deg);">
        Marie
      </p>
      <p style="font-size: 1.25rem; color: {colors.wine_brown}; font-family: 'La Luxe Serif', serif;">
        AND
      </p>
      <p style="font-size: 6.5rem; color: {colors.wine_brown}; font-family: 'Le Jour Script', cursive; transform: rotate(-9deg);">
        Ponch
      </p>
    </div>

    <div style="color: {colors.wine_brown}; font-family: 'EB Garamond', serif; letter-spacing: 0.2em;">
      <p class="text-base pb-4">
        request the pleasure of your company
        <br>
        to celebrate their marriage
      </p>
      <p class="pb-4">
        <span class="text-lg uppercase">
          friday, march 13, 2026
        </span>
      <br>
        at <b>1:00</b> in the afternoon
      </p>
      <p class="pb-4 text-sm">
        <span class="uppercase">
          Chapel on the Hill
        </span>
        <br>
        Don Bosco Batulao, Nasugbu, Batangas
      </p>
      <p class="text-sm italic pb-2" style="letter-spacing: 0.075em;">
        Reception to follow at
      </p>
      <p class="pb-4">
        <span class="uppercase">
          Serenescapes Bed and Breakfast
        </span>
        <br>
        Alfonso, Cavite
      </p>
    </div>
	</div>
</div>

<style>
	.names-section {
		background-image: url('/images/flower_red.png');
		background-size: contain;
		background-position: center;
		background-repeat: no-repeat;
	}
</style>