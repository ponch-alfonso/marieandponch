<svelte:head>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
	<link href="https://fonts.googleapis.com/css2?family=Bellefair&family=EB+Garamond:ital@1&display=swap" rel="stylesheet">
</svelte:head>

<div class="w-full flex justify-center overflow-y-auto py-8 text-center">
  <div class="text-center max-w-4xl mx-auto px-4">
    <p class="attire-guide">
      attire guide
    </p>
    <p class="formal-attire pb-6">
      Formal Attire
    </p>

    <div class="pb-4">
      <div class="pb-2 flex justify-center items-center ">
        <div class="color-circles">
          <div class="circle" style="background-color: #a79277;"></div>
          <div class="circle" style="background-color: #d1bb9e;"></div>
          <div class="circle" style="background-color: #ead8c0;"></div>
          <div class="circle" style="background-color: #fff2e1;"></div>
        </div>
        
        <img src="/images/barong.png" alt="Barong" class="attire-image" />
        <img src="/images/filipiniana.png" alt="Filipiniana" class="attire-image" />
        
        <div class="color-circles">
          <div class="circle" style="background-color: #d1bb9e;"></div>
          <div class="circle" style="background-color: #ead8c0;"></div>
          <div class="circle" style="background-color: #fff2e1;"></div>
        </div>
      </div>
      <p class="attire-guide-text">
        <b>Gentlemen:</b> Plain Barong and Pants in Beige or Light Brown
      </p>
      <p class="attire-guide-text">
        <b>Ladies:</b> Modern Filipiniana in Beige or Cream 
      </p>
    </div>
    
    <img src="/images/curly_line.png" alt="Decorative line" class="decorative-line" />

    <div class="pb-4">
      <p class="section-header">
        unplugged ceremony
      </p>
      <p class="normal-text">
        Your presence, not your pictures, is the greatest gift.
      </p>
      <p class="normal-text">
        Please put your phones away and be with us in this moment.
      </p>
    </div>

    <div class="pb-4 text-center">
      <p class="section-header">
        adult-only event
      </p>
      <p class="normal-text w-80 mx-auto">
        While we love your little ones, we kindly ask that the ceremony be reserved for adults.
      </p>
    </div>
  </div>
</div>

<style>
	.attire-guide {
		font-family: 'Bellefair', serif;
		font-size: clamp(1.8rem, 5vw, 2.95rem);
		color: #6e2d1a;
		text-transform: uppercase;
		letter-spacing: 0.2em;
	}

	.formal-attire {
		font-family: 'EB Garamond', serif;
		font-size: clamp(1.2rem, 3vw, 1.84rem);
		color: #6e2d1a;
		font-style: italic;
    margin-top: -1rem;
	}

  .attire-guide-text {
   font-family: 'EB Garamond', serif; 
   font-size: clamp(0.9rem, 2vw, 1.1rem); 
   color: #6e2d1a;
  }

	.section-header {
		font-family: 'Bellefair', serif;
		font-size: clamp(1rem, 2.5vw, 1.25rem);
		color: #6e2d1a;
		text-transform: uppercase;
		letter-spacing: 0.2em;
	}  

  .normal-text {
   font-family: 'EB Garamond', serif; 
   font-size: clamp(0.9rem, 2vw, 1.1rem); 
   color: #6e2d1a;    
  }

  .color-circles {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 1rem;
    margin: 1rem 0;
  }

  .circle {
    width: 25px;
    height: 25px;
    border-radius: 50%;
  }

  @media (min-width: 768px) {
    .circle {
      width: 50px;
      height: 50px;
    }
  }

  .attire-image {
    width: 150px;
    height: auto;
    object-fit: contain;
    transform: scale(1.25);
  }

  @media (max-width: 768px) {
    .attire-image {
      width: 120px;
      transform: scale(1.15);
    }
  }

  .decorative-line {
    width: clamp(50px, 30vw, 100px);
    height: auto;
    margin: 0 auto;
    display: block;
  }
</style>
