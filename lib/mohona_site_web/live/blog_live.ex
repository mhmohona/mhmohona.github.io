defmodule MohonaSiteWeb.BlogLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    posts = MohonaSite.Content.published_posts() |> Enum.sort_by(& &1.date, {:desc, Date})
    {:ok, assign(socket, posts: posts, search: "")}
  end

  @impl true
  def handle_event("search", %{"query" => query}, socket) do
    filtered = filter_posts(query, socket.assigns.posts)
    {:noreply, assign(socket, search: query, filtered_posts: filtered)}
  end

  defp filter_posts("", posts), do: posts
  defp filter_posts(query, posts) do
    query_lower = String.downcase(query)
    Enum.filter(posts, fn post ->
      String.contains?(String.downcase(post.title), query_lower) ||
        String.contains?(String.downcase(post.description || ""), query_lower) ||
        Enum.any?(post.tags, &String.contains?(String.downcase(&1), query_lower))
    end)
  end

  @impl true
  def render(assigns) do
    assigns = assign(assigns, :display_posts, assigns[:filtered_posts] || assigns.posts)

    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <h1 class="text-4xl font-bold mb-8">Blog</h1>

      <div class="mb-6">
        <input
          type="text"
          phx-debounce="300"
          phx-keyup="search"
          placeholder="Search posts..."
          value={@search}
          class="w-full px-4 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-800 text-gray-900 dark:text-gray-100"
        />
      </div>

      <div class="space-y-8">
        <%= for post <- @display_posts do %>
          <article class="border-b border-gray-200 dark:border-gray-700 pb-8">
            <h2 class="text-2xl font-semibold mb-2">
              <.link navigate={"/blog/#{post.slug}"} class="text-blue-600 dark:text-blue-400 hover:underline">
                <%= post.title %>
              </.link>
            </h2>
            <p class="text-gray-600 dark:text-gray-400 text-sm mb-3">
              <%= Calendar.strftime(post.date, "%B %d, %Y") %>
            </p>
            <p class="text-gray-700 dark:text-gray-300 mb-3">
              <%= post.description %>
            </p>
            <div class="flex flex-wrap gap-2">
              <%= for tag <- post.tags do %>
                <.link navigate={"/tags/#{tag}"} class="inline-block bg-gray-200 dark:bg-gray-700 text-gray-700 dark:text-gray-300 px-2 py-1 rounded text-xs hover:bg-gray-300 dark:hover:bg-gray-600">
                  <%= tag %>
                </.link>
              <% end %>
            </div>
          </article>
        <% end %>
      </div>

      <%= if Enum.empty?(@display_posts) do %>
        <p class="text-center text-gray-600 dark:text-gray-400 mt-8">
          No posts found.
        </p>
      <% end %>
    </div>
    """
  end
end
