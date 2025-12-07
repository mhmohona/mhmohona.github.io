defmodule MohonaSiteWeb do
  def controller do
    quote do
      use Phoenix.Controller, namespace: MohonaSiteWeb
      import Plug.Conn
      import MohonaSiteWeb.Gettext
      alias MohonaSiteWeb.Router.Helpers, as: Routes
    end
  end

  def live_view do
    quote do
      use Phoenix.LiveView,
        layout: {MohonaSiteWeb.Layouts, :app}

      unquote(view_helpers())
    end
  end

  def live_component do
    quote do
      use Phoenix.LiveComponent

      unquote(view_helpers())
    end
  end

  def router do
    quote do
      use Phoenix.Router

      import Plug.Conn
      import Phoenix.Controller
      import Phoenix.LiveView.Router
    end
  end

  def channel do
    quote do
      use Phoenix.Channel
      import MohonaSiteWeb.Gettext
    end
  end

  def html do
    quote do
      use Phoenix.Component

      import Phoenix.Component
    end
  end

  defp view_helpers do
    quote do
      import Phoenix.Component
      import Phoenix.LiveView.Helpers
      import Phoenix.VerifiedRoutes

      alias MohonaSiteWeb.Router.Helpers, as: Routes
    end
  end

  @doc """
  When used, dispatch to the appropriate controller/view/etc.
  """
  defmacro __using__(which) when is_atom(which) do
    apply(__MODULE__, which, [])
  end
end
