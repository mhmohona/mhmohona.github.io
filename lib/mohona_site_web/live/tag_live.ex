defmodule MohonaSiteWeb.TagLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(%{"tag" => tag}, _session, socket) do
    posts = MohonaSite.Content.by_tag(tag)
    {:ok, assign(socket, tag: tag, posts: posts)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <h1 class="text-4xl font-bold mb-8">Posts tagged: <%= @tag %></h1>
      <div class="space-y-6">
        <%= for post <- @posts do %>
          <article class="border-b border-gray-200 dark:border-gray-700 pb-6">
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
      <%= if Enum.empty?(@posts) do %>
        <p class="text-center text-gray-600 dark:text-gray-400 mt-8">
          No posts found for this tag.
        </p>
      <% end %>
    </div>
    """
  end
end
