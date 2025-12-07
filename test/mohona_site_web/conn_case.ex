defmodule MohonaSiteWeb.ConnCase do
  use ExUnit.CaseTemplate

  using do
    quote do
      import Plug.Conn
      import Phoenix.ConnTest
      import MohonaSiteWeb.ConnCase

      alias MohonaSiteWeb.Router.Helpers, as: Routes

      @endpoint MohonaSiteWeb.Endpoint
    end
  end

  setup _tags do
    {:ok, conn: Phoenix.ConnTest.build_conn()}
  end
end
