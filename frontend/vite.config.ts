import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    strictPort: false,
    open: false,
  },
  build: {
    outDir: 'dist',
    sourcemap: false,
    minify: 'terser',
  },
  define: {
    'process.env.VITE_INITIA_CHAIN_ID': JSON.stringify(process.env.VITE_INITIA_CHAIN_ID || 'insightly-1'),
    'process.env.VITE_TESTNET_RPC': JSON.stringify(process.env.VITE_TESTNET_RPC || 'https://rpc.testnet.initia.xyz:443'),
  }
})
