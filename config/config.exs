import Config

config :mohona_site, MohonaSiteWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Phoenix.Endpoint.Cowboy2Adapter,
  render_errors: [
    formats: [html: MohonaSiteWeb.ErrorHTML, json: MohonaSiteWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: MohonaSite.PubSub,
  live_view: [signing_salt: "mohona_site"]

config :mohona_site, MohonaSiteWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "mohona_site_secret_key_base_for_development_only_change_in_production"

config :esbuild,
  version: "0.10.0",
  default: [
    args: ~w(app.js --bundle --target=es2017 --format=esm --outdir=../priv/static/assets --external:/images/* --external:/fonts/*),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => Path.expand("../deps", __DIR__)}
  ]

config :tailwind,
  version: "3.4.1",
  default: [
    args: ~w(
      --config=../config/tailwind.config.js
      --input=app.css
      --output=../priv/static/assets/app.css
    ),
    cd: Path.expand("../assets", __DIR__)
  ]

config :logger, :console, format: "$time $metadata[$level] $message\n"

config :phoenix, :stacktrace_depth, 20

config :phoenix, :plug_init_mode, :runtime

config :mohona_site,
  site_name: "Mahfuza's Memoization",
  site_url: "https://mhmohona.github.io",
  author: "Mahfuza Humayra Mohona",
  description: "Personal blog and portfolio of Mahfuza Humayra Mohona"
