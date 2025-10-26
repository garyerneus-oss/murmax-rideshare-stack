import type { Config } from 'tailwindcss'
const config: Config = {
  content: ['./app/**/*.{js,ts,jsx,tsx,mdx}','./components/**/*.{js,ts,jsx,tsx,mdx}'],
  theme: {
    extend: {
      colors: { murmax: { red: '#E10600', black: '#0F0F10', white: '#FFFFFF' } }
    }
  },
  plugins: []
}
export default config
