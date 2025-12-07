defmodule MohonaSiteWeb.SitemapController do
  use MohonaSiteWeb, :controller

  def index(conn, _params) do
    site_url = Application.get_env(:mohona_site, :site_url, "https://mhmohona.github.io")
    posts = MohonaSite.Content.published_posts()

    urls = [
      {"#{site_url}/", "2024-01-01", "monthly", "1.0"},
      {"#{site_url}/about", "2024-01-01", "monthly", "0.8"},
      {"#{site_url}/blog", "2024-01-01", "daily", "0.9"},
      {"#{site_url}/projects", "2024-01-01", "monthly", "0.7"},
      {"#{site_url}/contact", "2024-01-01", "monthly", "0.5"}
    ] ++
      Enum.map(posts, fn post ->
        {"#{site_url}/blog/#{post.slug}", Date.to_string(post.date), "monthly", "0.8"}
      end)

    sitemap = build_sitemap(urls)

    conn
    |> put_resp_content_type("application/xml")
    |> send_resp(200, sitemap)
  end

  defp build_sitemap(urls) do
    url_entries =
      Enum.map(urls, fn {loc, lastmod, changefreq, priority} ->
        """
        <url>
          <loc>#{escape_xml(loc)}</loc>
          <lastmod>#{lastmod}</lastmod>
          <changefreq>#{changefreq}</changefreq>
          <priority>#{priority}</priority>
        </url>
        """
      end)
      |> Enum.join("\n")

    """
    <?xml version="1.0" encoding="UTF-8"?>
    <urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
      #{url_entries}
    </urlset>
    """
  end

  defp escape_xml(text), do: String.replace(text, ["&", "<", ">", "\"", "'"], ["&amp;", "&lt;", "&gt;", "&quot;", "&apos;"])
end
