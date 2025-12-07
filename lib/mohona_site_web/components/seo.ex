defmodule MohonaSiteWeb.SEO do
  @moduledoc """
  SEO helper functions for generating meta tags
  """
  import Phoenix.Component

  def meta_tags(assigns) do
    site_url = Application.get_env(:mohona_site, :site_url, "https://mhmohona.github.io")
    site_name = Application.get_env(:mohona_site, :site_name, "Mahfuza's Memoization")
    author = Application.get_env(:mohona_site, :author, "Mahfuza Humayra Mohona")

    assigns =
      assigns
      |> assign(:site_url, site_url)
      |> assign(:site_name, site_name)
      |> assign(:author, author)
      |> assign(:title, assigns[:page_title] || assigns[:title] || site_name)
      |> assign(:description, assigns[:page_description] || assigns[:description] || Application.get_env(:mohona_site, :description, ""))
      |> assign(:url, assigns[:page_url] || assigns[:url] || site_url)
      |> assign(:image, assigns[:page_image] || assigns[:image] || "#{site_url}/images/profile.gif")
      |> assign(:type, assigns[:page_type] || assigns[:type] || "website")

    ~H"""
    <meta name="description" content={@description} />
    <meta name="author" content={@author} />
    <link rel="canonical" href={@url} />

    <!-- Open Graph -->
    <meta property="og:type" content={@type} />
    <meta property="og:title" content={@title} />
    <meta property="og:description" content={@description} />
    <meta property="og:url" content={@url} />
    <meta property="og:image" content={@image} />
    <meta property="og:site_name" content={@site_name} />

    <!-- Twitter Card -->
    <meta name="twitter:card" content="summary" />
    <meta name="twitter:title" content={@title} />
    <meta name="twitter:description" content={@description} />
    <meta name="twitter:image" content={@image} />
    """
  end
end

