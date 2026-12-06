// Next.js only declares types for CSS Modules (*.module.css). This covers plain
// side-effect imports such as `import '@/app/ui/global.css'`, which TypeScript 6+
// checks by default.
declare module '*.css';
