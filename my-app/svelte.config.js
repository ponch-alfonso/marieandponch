import adapter from '@sveltejs/adapter-static';
import { vitePreprocess } from '@sveltejs/vite-plugin-svelte';

/** @type {import('@sveltejs/kit').Config} */
const config = {
	// Consult https://svelte.dev/docs/kit/integrations
	// for more information about preprocessors
	preprocess: vitePreprocess(),

	kit: {
		// adapter-static for Firebase Hosting deployment
		// fallback: 'index.html' enables SPA mode for client-side routing
		adapter: adapter({
			fallback: 'index.html'
		})
	}
};

export default config;
