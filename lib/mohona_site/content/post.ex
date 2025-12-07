defmodule MohonaSite.Content.Post do
  @enforce_keys [:id, :title, :body, :description, :tags, :date, :slug]
  defstruct [:id, :title, :body, :description, :tags, :date, :slug, :cover]

  def build(filename, attrs, body) do
    [year, month, day, slug] = parse_date_slug(filename)
    
    # Parse date from attrs if available, otherwise use filename
    date = case attrs[:date] || attrs["date"] do
      nil -> Date.from_erl!({year, month, day})
      date_str when is_binary(date_str) -> 
        case Date.from_iso8601(date_str) do
          {:ok, d} -> d
          _ -> Date.from_erl!({year, month, day})
        end
      %Date{} = d -> d
      {y, m, d} when is_integer(y) -> Date.from_erl!({y, m, d})
      _ -> Date.from_erl!({year, month, day})
    end

    struct!(__MODULE__, [
      id: slug,
      title: attrs[:title] || attrs["title"] || slug,
      body: body,
      description: attrs[:description] || attrs["description"] || "",
      tags: parse_tags(attrs[:tags] || attrs["tags"] || []),
      date: date,
      slug: attrs[:slug] || attrs["slug"] || slug,
      cover: attrs[:cover] || attrs["cover"]
    ])
  end

  defp parse_date_slug("" <> filename) do
    case Regex.run(~r/(\d{4})-(\d{2})-(\d{2})-(.+)\.md$/, filename) do
      [_, year, month, day, slug] ->
        [String.to_integer(year), String.to_integer(month), String.to_integer(day), slug]

      nil ->
        slug = String.replace_suffix(filename, ".md", "")
        [2024, 1, 1, slug]
    end
  end

  defp parse_tags(tags) when is_list(tags), do: tags
  defp parse_tags(tags) when is_binary(tags), do: String.split(tags, ",") |> Enum.map(&String.trim/1)
  defp parse_tags(_), do: []
end
