defmodule MohonaSiteWeb.HomeLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    recent_posts = MohonaSite.Content.recent_posts(5)
    site_url = Application.get_env(:mohona_site, :site_url, "https://mhmohona.github.io")
    {:ok,
     assign(socket,
       recent_posts: recent_posts,
       page_title: "Mahfuza's Memoization",
       page_description: "Personal blog and portfolio of Mahfuza Humayra Mohona",
       page_url: site_url,
       page_image: "#{site_url}/images/profile.gif"
     )}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <div class="text-center mb-12">
        <h1 class="text-4xl font-bold mb-4">Hello! Peace be upon you.</h1>
        <p class="text-xl text-gray-600 dark:text-gray-300">
          <strong>I am Mahfuza.</strong>
        </p>
        <p class="mt-4 text-gray-700 dark:text-gray-200">
          Currently, I am an Outreachy '21 Intern in Wikipedia.
        </p>
        <p class="mt-2 text-gray-700 dark:text-gray-200">
          I worked on <a href="https://mentorship.lfx.linuxfoundation.org/project/523735c3-9cb9-466f-977b-5719635a5ce7" class="text-blue-600 dark:text-blue-400 hover:underline">Integration of Kyverno with Litmus for chaos testing</a> project as mentee under <a href="https://lfx.linuxfoundation.org/tools/mentorship/" class="text-blue-600 dark:text-blue-400 hover:underline">Linux Foundation Mentorship Program</a>.
        </p>
        <p class="mt-2 text-gray-700 dark:text-gray-200">
          I am a Co-Coordinator of <a href="https://www.facebook.com/mstech.info/" class="text-blue-600 dark:text-blue-400 hover:underline">Microsoft Technical Community-BD</a> which is a Microsoft approved technical forum and volunteer organizations that strive to distribute technical knowledge.
        </p>
        <div class="mt-6">
          <img src="/images/profile.gif" alt="Profile" class="mx-auto rounded-lg" />
        </div>
        <p class="mt-4 italic text-gray-600 dark:text-gray-300">
          I chose programming as my career as I enjoy coding - facing problems, finding it's solution, implementing; the whole process is so satisfying!
        </p>
      </div>

      <div class="mt-12">
        <h2 class="text-2xl font-bold mb-6">Recent Posts</h2>
        <div class="space-y-6">
          <%= for post <- @recent_posts do %>
            <article class="border-b border-gray-200 dark:border-gray-700 pb-6">
              <h3 class="text-xl font-semibold mb-2">
                <.link navigate={"/blog/#{post.slug}"} class="text-blue-600 dark:text-blue-400 hover:underline">
                  <%= post.title %>
                </.link>
              </h3>
              <p class="text-gray-600 dark:text-gray-400 text-sm mb-2">
                <%= Calendar.strftime(post.date, "%B %d, %Y") %>
              </p>
              <p class="text-gray-700 dark:text-gray-300">
                <%= post.description %>
              </p>
              <div class="mt-2">
                <%= for tag <- post.tags do %>
                  <span class="inline-block bg-gray-200 dark:bg-gray-700 text-gray-700 dark:text-gray-300 px-2 py-1 rounded text-xs mr-2">
                    <%= tag %>
                  </span>
                <% end %>
              </div>
            </article>
          <% end %>
        </div>
        <div class="mt-6 text-center">
          <.link navigate={"/blog"} class="text-blue-600 dark:text-blue-400 hover:underline">
            View all posts →
          </.link>
        </div>
      </div>

      <div class="mt-12">
        <h2 class="text-2xl font-bold mb-6">Related Projects</h2>
        <ul class="space-y-4">
          <li>
            <a href="https://github.com/mozilla/glean-dictionary" class="text-blue-600 dark:text-blue-400 hover:underline font-semibold">
              Glean Dictionary
            </a>
            <p class="text-gray-600 dark:text-gray-400 text-sm mt-1">
              The Glean dictionary aims to provide a comprehensive index of datasets generated inside Mozilla for newer applications using the Glean SDK.
            </p>
          </li>
          <li>
            <a href="https://github.com/mhmohona/MicrosoftML-ProjectShowcasing" class="text-blue-600 dark:text-blue-400 hover:underline font-semibold">
              Microsoft ML Project Showcasing Challenge
            </a>
            <p class="text-gray-600 dark:text-gray-400 text-sm mt-1">
              A repository to keep all open sources projects created by individuals or study groups of Microsoft ML Scholarship.
            </p>
          </li>
          <li>
            <a href="https://github.com/mhmohona/awesome-mldotnet" class="text-blue-600 dark:text-blue-400 hover:underline font-semibold">
              Awesome ML.Net
            </a>
            <p class="text-gray-600 dark:text-gray-400 text-sm mt-1">
              A collection of awesome ML.NET tutorials, blogs and projects.
            </p>
          </li>
        </ul>
      </div>
    </div>
    """
  end
end
