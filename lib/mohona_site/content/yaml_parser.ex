defmodule MohonaSite.Content.YAMLParser do
  @moduledoc """
  Custom parser for NimblePublisher that handles YAML frontmatter.
  """
  
  def parse(_path, contents) do
    if String.starts_with?(contents, "---\n") do
      # Remove the leading ---
      contents = String.trim_leading(contents, "---\n")
      
      # Split on the closing ---
      case String.split(contents, "\n---\n", parts: 2) do
        [yaml_frontmatter, body] ->
          case YamlElixir.read_from_string(yaml_frontmatter) do
            {:ok, metadata} -> {metadata, body}
            {:error, reason} -> raise "Failed to parse YAML frontmatter: #{inspect(reason)}"
          end
        
        [contents] ->
          # No closing --- found, treat entire content as body
          {%{}, contents}
      end
    else
      {%{}, contents}
    end
  end
end
