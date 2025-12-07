defmodule MohonaSiteWeb.ErrorLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(%{"path" => _path}, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8 text-center">
      <h1 class="text-6xl font-bold mb-4">404</h1>
      <p class="text-xl text-gray-600 dark:text-gray-400 mb-8">
        Page not found
      </p>
      <.link navigate={"/"} class="text-blue-600 dark:text-blue-400 hover:underline">
        Return to home
      </.link>
    </div>
    """
  end
end
