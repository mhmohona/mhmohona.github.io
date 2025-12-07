import Config

if config_env() == :prod do
  config :mohona_site, MohonaSiteWeb.Endpoint,
    url: [host: System.get_env("PHX_HOST", "mhmohona.github.io"), port: 443, scheme: "https"],
    http: [
      ip: {0, 0, 0, 0, 0, 0, 0, 0},
      port: String.to_integer(System.get_env("PORT", "4000"))
    ],
    secret_key_base: System.get_env("SECRET_KEY_BASE") || raise("SECRET_KEY_BASE env var required")

  config :mohona_site,
    site_url: System.get_env("SITE_URL", "https://mhmohona.github.io")
end
