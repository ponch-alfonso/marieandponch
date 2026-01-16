<script lang="ts">
	import { GUEST_MAP } from './guest-seating-mapping';

	interface Props {
		guestId?: string;
	}

	let { guestId = undefined }: Props = $props();

	// Look up guest information
	const guestInfo = $derived(guestId ? GUEST_MAP.get(guestId) : undefined);
	const guestNames = $derived(guestInfo?.names);
	const seats = $derived(guestInfo?.seats);
</script>

<svelte:head>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
	<link href="https://fonts.googleapis.com/css2?family=Bellefair&display=swap" rel="stylesheet">
	<link href="https://fonts.googleapis.com/css2?family=EB+Garamond&display=swap" rel="stylesheet">
</svelte:head>

<div class="h-full w-full flex items-center justify-center flex-col text-center px-8 overflow-y-auto py-8">
	<p class="rsvp-title">
    RSVP
  </p>
  {#if guestNames && seats !== undefined}
    <p class="rsvp-text pb-2">
      {guestNames.join(' and ')},
    </p>
    <p class="rsvp-text pb-4">
      We have reserved <span class="seat-number">{seats}</span> {seats === 1 ? 'seat' : 'seats'} for you.
    </p>
  {:else}
    <p class="rsvp-text pb-4">
      We've saved seats for you! 
    </p>
    <p class="small-text pb-2">
      Please refer to your RSVP card for the number of seats for your party. 
      <br>
      We are only able to host those directly invited. Thank you for your understanding!
    </p>
  {/if}
  
  <a href="https://docs.google.com/forms/d/1F69KRspMOd1OjvGZsnpyufuOkIRAXQWjRRdEhROqJZo/viewform?pli=1&pli=1&edit_requested=true" target="_blank" rel="noopener noreferrer" class="rsvp-button">
    RSVP Now
  </a>
  
  <p class="normal-text pt-4">
    Kindly respond on or before January 31, 2026.
  </p>
  
  <div class="footer-logo mt-8">
    <img src="/images/logo_cream.png" alt="Logo" class="logo-image" />
  </div>
</div>

<style>
  .rsvp-title {
    font-family: 'Bellefair', serif;
    font-size: 3.3rem;
    letter-spacing: 0.3rem;
    color: white;
  }

  .rsvp-text {
    font-family: 'EB Garamond', serif;
    font-size: 1.30rem;
    letter-spacing: 0.1rem;
    color: white;
  }

  .normal-text {
    font-family: 'EB Garamond', serif;
    font-size: 1.0rem;
    color: white;
  }  

  .small-text {
    font-family: 'EB Garamond', serif;
    font-size: 0.80rem;
    color: white;
  }    

  .rsvp-button {
    display: inline-block;
    padding: 1rem 3rem;
    background-color: #ebdbce;
    color: #6e2d1a;
    text-decoration: none;
    border-radius: 0.5rem;
    font-size: 1.2rem;
    font-weight: 500;
    transition: background-color 0.3s;
    margin-top: 1.5rem;
    min-width: 200px;
    text-align: center;
  }

  .rsvp-button:hover {
    background-color: #6e2d1a;
    color: #ebdbce;
  }

  .seat-number {
    font-weight: bold;
    text-decoration: underline;
    font-size: 1.5rem;
  }

  .footer-logo {
    opacity: 0.8;
  }

  .logo-image {
    max-width: 150px;
    height: auto;
  }
</style>
