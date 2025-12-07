defmodule MohonaSite.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      MohonaSiteWeb.Telemetry,
      {Phoenix.PubSub, name: MohonaSite.PubSub},
      MohonaSiteWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: MohonaSite.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    MohonaSiteWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
