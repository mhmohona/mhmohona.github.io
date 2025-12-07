defmodule MohonaSiteWeb.Router do
  use MohonaSiteWeb, :router

  import Phoenix.LiveView.Router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {MohonaSiteWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", MohonaSiteWeb do
    pipe_through :browser

    live "/", HomeLive, :index
    live "/about", AboutLive, :index
    live "/blog", BlogLive, :index
    live "/blog/:slug", PostLive, :show
    live "/projects", ProjectsLive, :index
    live "/contact", ContactLive, :index
    live "/tags/:tag", TagLive, :show
  end

  scope "/", MohonaSiteWeb do
    pipe_through :browser

    get "/rss.xml", RssController, :index
    get "/sitemap.xml", SitemapController, :index
  end


  if Application.compile_env(:mohona_site, :dev_routes, false) do
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: MohonaSiteWeb.Telemetry
    end
  end
end
