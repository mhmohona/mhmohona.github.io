defmodule MohonaSiteWeb.RssController do
  use MohonaSiteWeb, :controller

  def index(conn, _params) do
    posts = MohonaSite.Content.published_posts() |> Enum.sort_by(& &1.date, {:desc, Date})
    site_url = Application.get_env(:mohona_site, :site_url, "https://mhmohona.github.io")
    site_name = Application.get_env(:mohona_site, :site_name, "Mahfuza's Memoization")

    rss = build_rss(posts, site_url, site_name)

    conn
    |> put_resp_content_type("application/rss+xml")
    |> send_resp(200, rss)
  end

  defp build_rss(posts, site_url, site_name) do
    items =
      Enum.map(posts, fn post ->
        """
        <item>
          <title>#{escape_xml(post.title)}</title>
          <link>#{site_url}/blog/#{post.slug}</link>
          <guid>#{site_url}/blog/#{post.slug}</guid>
          <description>#{escape_xml(post.description || "")}</description>
          <pubDate>#{format_rss_date(post.date)}</pubDate>
        </item>
        """
      end)
      |> Enum.join("\n")

    """
    <?xml version="1.0" encoding="UTF-8"?>
    <rss version="2.0">
      <channel>
        <title>#{escape_xml(site_name)}</title>
        <link>#{site_url}</link>
        <description>#{escape_xml(site_name)} - Blog</description>
        <language>en-us</language>
        #{items}
      </channel>
    </rss>
    """
  end

  defp escape_xml(text), do: String.replace(text, ["&", "<", ">", "\"", "'"], ["&amp;", "&lt;", "&gt;", "&quot;", "&apos;"])

  defp format_rss_date(date) do
    date
    |> DateTime.new!(~T[00:00:00], "Etc/UTC")
    |> Calendar.strftime("%a, %d %b %Y %H:%M:%S %z")
  end
end
