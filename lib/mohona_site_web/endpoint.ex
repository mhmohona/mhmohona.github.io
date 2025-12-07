defmodule MohonaSiteWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :mohona_site

  @session_options [
    store: :cookie,
    key: "_mohona_site_key",
    signing_salt: "mohona_site_signing"
  ]

  socket "/live", Phoenix.LiveView.Socket,
    websocket: [connect_info: [session: @session_options]]

  socket "/phoenix", Phoenix.LiveView.Socket

  plug Plug.Static,
    at: "/",
    from: :mohona_site,
    gzip: false,
    only: ~w(assets fonts images favicon.ico robots.txt)

  if code_reloading? do
    socket "/phoenix/live_reload/socket", Phoenix.LiveReloader.Socket
    plug Phoenix.LiveReloader
    plug Phoenix.CodeReloader
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options
  plug MohonaSiteWeb.Router
end
