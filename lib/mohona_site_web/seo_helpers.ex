defmodule MohonaSiteWeb.SEOHelpers do
  @moduledoc """
  SEO helper functions for generating canonical URLs and meta tags.
  """
  @site_url "https://mhmohona.github.io"

  def canonical_url(path) when is_binary(path) do
    @site_url <> path
  end

  def canonical_url(assigns) when is_map(assigns) do
    path = Map.get(assigns, :request_path) || Map.get(assigns, "request_path") || "/"
    canonical_path = Map.get(assigns, :canonical_path) || Map.get(assigns, "canonical_path")
    
    case canonical_path do
      nil -> @site_url <> path
      path -> @site_url <> path
    end
  end

  def canonical_url(_), do: @site_url <> "/"

  def absolute_image_url(image_path) when is_binary(image_path) do
    if String.starts_with?(image_path, "http://") or String.starts_with?(image_path, "https://") do
      image_path
    else
      @site_url <> image_path
    end
  end

  def absolute_image_url(_), do: nil
end

