defmodule MohonaSiteWeb.ProjectsLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    projects = [
      %{
        title: "Glean Dictionary",
        url: "https://github.com/mozilla/glean-dictionary",
        description: "The Glean dictionary aims to provide a comprehensive index of datasets generated inside Mozilla for newer applications using the Glean SDK."
      },
      %{
        title: "Microsoft ML Project Showcasing Challenge",
        url: "https://github.com/mhmohona/MicrosoftML-ProjectShowcasing",
        description: "A repository to keep all open sources projects created by individuals or study groups of Microsoft ML Scholarship."
      },
      %{
        title: "Awesome ML.Net",
        url: "https://github.com/mhmohona/awesome-mldotnet",
        description: "A collection of awesome ML.NET tutorials, blogs and projects."
      }
    ]
    {:ok, assign(socket, projects: projects)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <h1 class="text-4xl font-bold mb-8">Projects</h1>
      <div class="grid gap-6 md:grid-cols-2">
        <%= for project <- @projects do %>
          <div class="border border-gray-200 dark:border-gray-700 rounded-lg p-6 hover:shadow-lg transition-shadow">
            <h2 class="text-xl font-semibold mb-2">
              <a href={project.url} class="text-blue-600 dark:text-blue-400 hover:underline" target="_blank" rel="noopener noreferrer">
                <%= project.title %>
              </a>
            </h2>
            <p class="text-gray-600 dark:text-gray-400">
              <%= project.description %>
            </p>
          </div>
        <% end %>
      </div>
    </div>
    """
  end
end
