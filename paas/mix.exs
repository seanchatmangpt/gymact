defmodule GymactPaaS.MixProject do
  use Mix.Project

  def project do
    [
      app: :gymact_paas,
      version: "26.8.22",
      elixir: "~> 1.18",
      elixirc_paths: elixirc_paths(),
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: [verify: ["compile --warnings-as-errors", "gymact.paas.generate", "compile --force --warnings-as-errors", "test"]]
    ]
  end

  def application do
    [extra_applications: [:logger, :crypto]]
  end

  defp elixirc_paths, do: ["lib", "generated/ash"]

  defp deps do
    [
      {:ash, "~> 3.0 and >= 3.38.0"},
      {:ash_postgres, "~> 2.0"},
      {:db_connection, "~> 2.0 and >= 2.10.3"},
      # SWAP_TO_HEX_ON_RELEASE
      {:ash_r2rml, path: "../../ash_r2rml", app: false}
    ]
  end
end
