const esbuild = require("esbuild")

const args = process.argv.slice(2)
const watch = args.includes("--watch")
const isDev = process.env.NODE_ENV !== "production"

const config = {
  entryPoints: ["assets/app.js"],
  bundle: true,
  outdir: "../priv/static/assets",
  external: ["/images/*", "/fonts/*"],
  logLevel: "info",
  target: "es2017",
  format: "esm",
  sourcemap: isDev,
  minify: !isDev,
  watch: watch && {
    onRebuild(error, result) {
      if (error) console.error("[watch] build failed", error)
      else console.log("[watch] build finished", result)
    },
  },
}

if (watch) {
  esbuild.build(config).then(() => {
    console.log("[watch] watching for changes...")
  })
} else {
  esbuild.build(config).catch(() => process.exit(1))
}
