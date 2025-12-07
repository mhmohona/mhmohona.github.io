defmodule MohonaSiteWeb.AboutLive do
  use MohonaSiteWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto px-4 py-8">
      <h1 class="text-4xl font-bold mb-8">About</h1>
      <div class="prose prose-lg dark:prose-invert max-w-none">
        <p class="text-lg">
          <strong>I am Mahfuza.</strong>
        </p>
        <p>
          Currently, I am an Outreachy '21 Intern in Wikipedia.
        </p>
        <p>
          I worked on <a href="https://mentorship.lfx.linuxfoundation.org/project/523735c3-9cb9-466f-977b-5719635a5ce7" class="text-blue-600 dark:text-blue-400 hover:underline">Integration of Kyverno with Litmus for chaos testing</a> project as mentee under <a href="https://lfx.linuxfoundation.org/tools/mentorship/" class="text-blue-600 dark:text-blue-400 hover:underline">Linux Foundation Mentorship Program</a>.
        </p>
        <p>
          I am a Co-Coordinator of <a href="https://www.facebook.com/mstech.info/" class="text-blue-600 dark:text-blue-400 hover:underline">Microsoft Technical Community-BD</a> which is a Microsoft approved technical forum and volunteer organizations that strive to distribute technical knowledge.
        </p>
        <div class="my-6">
          <img src="/images/profile.gif" alt="Profile" class="rounded-lg" />
        </div>
        <p class="italic">
          I chose programming as my career as I enjoy coding - facing problems, finding it's solution, implementing; the whole process is so satisfying!
        </p>
      </div>
    </div>
    """
  end
end
