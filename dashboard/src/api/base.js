// Where the Waffle API lives.
// Waffle only runs in Docker: the bot serves the built dashboard, so the API is
// on the same address as the page (http://localhost:3003).
// VITE_API_URL can override this at build time (an empty value means same address).
export const API_URL = import.meta.env.VITE_API_URL ?? ''
