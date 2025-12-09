import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import { nodePolyfills } from "vite-plugin-node-polyfills"; // <-- Import the plugin

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    react(),
    // Add the polyfills plugin here
    nodePolyfills({
      // To add only specific polyfills, list them here.
      // 'buffer' and 'process' are most common for Solana/crypto libs.
      include: ["buffer", "process"],

      // Whether to polyfill specific globals
      globals: {
        Buffer: true,
        global: true, // often needed for other libraries
        process: true,
      },
    }),
  ],
});
