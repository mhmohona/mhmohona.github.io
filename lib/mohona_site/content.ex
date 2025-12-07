defmodule MohonaSite.Content do
  use NimblePublisher,
    build: MohonaSite.Content.Post,
    from: "priv/content/posts/**/*.md",
    as: :posts,
    parser: MohonaSite.Content.YAMLParser,
    highlighters: [:makeup_elixir, :makeup_erlang, :makeup_js, :makeup_python]

  def all_posts, do: @posts

  def published_posts do
    today = Date.utc_today()
    Enum.filter(@posts, fn post ->
      case Date.compare(post.date, today) do
        :lt -> true
        :eq -> true
        :gt -> false
      end
    end)
  end

  def recent_posts(limit \\ 5) do
    published_posts()
    |> Enum.sort_by(& &1.date, {:desc, Date})
    |> Enum.take(limit)
  end

  def get_by_slug!(slug) do
    Enum.find(all_posts(), &(&1.slug == slug)) ||
      raise "Post with slug #{slug} not found"
  end

  def by_tag(tag) do
    published_posts()
    |> Enum.filter(&(tag in &1.tags))
    |> Enum.sort_by(& &1.date, {:desc, Date})
  end

  def all_tags do
    published_posts()
    |> Enum.flat_map(& &1.tags)
    |> Enum.uniq()
    |> Enum.sort()
  end

  def posts_by_date do
    published_posts()
    |> Enum.group_by(& &1.date)
    |> Enum.sort_by(fn {date, _} -> date end, {:desc, Date})
  end
end
