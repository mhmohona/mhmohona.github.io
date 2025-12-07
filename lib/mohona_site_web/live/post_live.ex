defmodule MohonaSiteWeb.PostLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(%{"slug" => slug}, _session, socket) do
    post = MohonaSite.Content.get_by_slug!(slug)
    all_posts = MohonaSite.Content.published_posts() |> Enum.sort_by(& &1.date, {:desc, Date})
    current_index = Enum.find_index(all_posts, &(&1.slug == slug))
    prev_post = if current_index, do: Enum.at(all_posts, current_index + 1)
    next_post = if current_index && current_index > 0, do: Enum.at(all_posts, current_index - 1)

    reading_time = estimate_reading_time(post.body)
    site_url = Application.get_env(:mohona_site, :site_url, "https://mhmohona.github.io")

    {:ok,
     assign(socket,
       post: post,
       prev_post: prev_post,
       next_post: next_post,
       reading_time: reading_time,
       page_title: post.title,
       page_description: post.description,
       page_url: "#{site_url}/blog/#{post.slug}",
       page_image: post.cover || "#{site_url}/images/profile.gif",
       page_type: "article"
     )}
  end

  defp estimate_reading_time(body) do
    words = String.split(body, ~r/\s+/) |> length()
    minutes = max(1, div(words, 200))
    "#{minutes} min read"
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <article>
        <h1 class="text-4xl font-bold mb-4"><%= @post.title %></h1>
        <div class="flex items-center gap-4 text-gray-600 dark:text-gray-400 text-sm mb-6">
          <time datetime={@post.date}>
            <%= Calendar.strftime(@post.date, "%B %d, %Y") %>
          </time>
          <span>•</span>
          <span><%= @reading_time %></span>
        </div>

        <%= if @post.cover do %>
          <img src={@post.cover} alt={@post.title} class="w-full rounded-lg mb-6" />
        <% end %>

        <div class="prose prose-lg dark:prose-invert max-w-none">
          <%= Phoenix.HTML.raw(Earmark.as_html!(@post.body, %Earmark.Options{code_class_prefix: "language-"})) %>
        </div>

        <div class="mt-8 pt-6 border-t border-gray-200 dark:border-gray-700">
          <div class="flex flex-wrap gap-2 mb-6">
            <%= for tag <- @post.tags do %>
              <.link navigate={"/tags/#{tag}"} class="inline-block bg-gray-200 dark:bg-gray-700 text-gray-700 dark:text-gray-300 px-3 py-1 rounded text-sm hover:bg-gray-300 dark:hover:bg-gray-600">
                <%= tag %>
              </.link>
            <% end %>
          </div>

          <nav class="flex justify-between mt-8">
            <%= if @prev_post do %>
              <.link navigate={"/blog/#{@prev_post.slug}"} class="text-blue-600 dark:text-blue-400 hover:underline">
                ← <%= @prev_post.title %>
              </.link>
            <% else %>
              <span></span>
            <% end %>
            <%= if @next_post do %>
              <.link navigate={"/blog/#{@next_post.slug}"} class="text-blue-600 dark:text-blue-400 hover:underline">
                <%= @next_post.title %> →
              </.link>
            <% else %>
              <span></span>
            <% end %>
          </nav>
        </div>
      </article>
    </div>
    """
  end
end
