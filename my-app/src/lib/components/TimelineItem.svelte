<script lang="ts">
	interface Props {
		image: string;
		label: string;
		position: 'left' | 'right';
	}

	let { image, label, position }: Props = $props();
</script>

<div class="timeline-item {position}">
  <div class="horizontal-line"></div>
	<div class="content">
		<img src={image} alt={label} />
		<p class="label">{label}</p>
	</div>
</div>

<style>
	.timeline-item {
		position: relative;
		display: flex;
		align-items: center;
		margin: 1.5rem 0;
		width: 50%;
	}

	.timeline-item.left {
		flex-direction: row;
		justify-content: flex-start;
		margin-left: auto;
		gap: 0;
	}

	.timeline-item.right {
		flex-direction: row-reverse;
		justify-content: flex-start;
		margin-right: auto;
		gap: 0;
	}

	.content {
		display: flex;
		flex-direction: column;
		align-items: center;
		gap: 0.5rem;
	}

	.content img {
		width: 80px;
		height: 80px;
		object-fit: contain;
	}

	.horizontal-line {
		width: 60px;
		height: 2px;
		background-color: #ffffff;
		z-index: 2;
	}

	.label {
		font-family: 'EB Garamond', serif;
		font-size: clamp(1rem, 1.5vw, 1.59rem);
		color: #ffffff;
	}

	@media (max-width: 768px) {
		.content img {
			width: 90px;
			height: 90px;
		}

		.horizontal-line {
			width: 40px;
		}

		.label {
			font-size: 1rem;
		}
	}
</style>
