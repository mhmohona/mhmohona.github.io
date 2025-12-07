defmodule MohonaSiteWeb.ContactLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <h1 class="text-4xl font-bold mb-8">Contact</h1>
      <div class="prose prose-lg dark:prose-invert max-w-none">
        <p>Feel free to reach out to me through any of the following channels:</p>
        <ul>
          <li>
            <strong>Email:</strong>
            <a href="mailto:mhmohona@gmail.com" class="text-blue-600 dark:text-blue-400 hover:underline">
              mhmohona@gmail.com
            </a>
          </li>
          <li>
            <strong>GitHub:</strong>
            <a href="https://github.com/mhmohona" class="text-blue-600 dark:text-blue-400 hover:underline" target="_blank" rel="noopener noreferrer">
              @mhmohona
            </a>
          </li>
          <li>
            <strong>LinkedIn:</strong>
            <a href="https://www.linkedin.com/in/mhmohona/" class="text-blue-600 dark:text-blue-400 hover:underline" target="_blank" rel="noopener noreferrer">
              Mahfuza Humayra Mohona
            </a>
          </li>
          <li>
            <strong>Twitter:</strong>
            <a href="https://twitter.com/mhmohona" class="text-blue-600 dark:text-blue-400 hover:underline" target="_blank" rel="noopener noreferrer">
              @mhmohona
            </a>
          </li>
          <li>
            <strong>Stack Overflow:</strong>
            <a href="https://stackoverflow.com/users/5380793/mahfuza-mohona" class="text-blue-600 dark:text-blue-400 hover:underline" target="_blank" rel="noopener noreferrer">
              mahfuza-mohona
            </a>
          </li>
        </ul>
      </div>
    </div>
    """
  end
end
