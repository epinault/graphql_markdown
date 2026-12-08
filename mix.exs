defmodule GraphqlMarkdown.MixProject do
  use Mix.Project

  @project_url "https://github.com/epinault/graphql_markdown"
  @version "1.2.0"

  def project do
    [
      app: :graphql_markdown,
      name: "Graphql Markdown",
      description: "A simple GraphQL JSON Schema to  Markdown generator",
      version: @version,
      elixir: "~> 1.16",
      source_url: @project_url,
      homepage_url: @project_url,
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      elixirc_paths: elixirc_paths(Mix.env()),
      docs: docs(),
      package: package(),
      hex: hex(),
      test_coverage: [summary: [threshold: 85]],
      aliases: aliases(),
      dialyzer: [
        ignore_warnings: ".dialyzer.ignore-warnings",
        list_unused_filters: true,
        plt_add_apps: [:mix],
        plt_file: {:no_warn, "priv/plts/project.plt"},
        plt_core_path: "priv/plts/core.plt"
      ]
    ]
  end

  def cli do
    [preferred_envs: [precommit: :test]]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      {:absinthe, "~> 1.7", optional: true},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:mix_audit, "~> 2.1", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev], runtime: false},
      {:ex_doc, "~> 0.30", only: [:dev, :test], runtime: false},
      {:jason, "~> 1.4"}
    ]
  end

  defp aliases do
    [
      precommit: [
        "format --check-formatted",
        "deps.unlock --check-unused",
        "compile --warnings-as-errors",
        "test --warnings-as-errors --cover",
        "credo --strict"
      ]
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: [
        {:"README.md", title: "Readme"},
        {:"LICENSE.md", title: "License"},
        {:"CONTRIBUTING.md", title: "Contributing"},
        "CODE_OF_CONDUCT.md",
        "CHANGELOG.md"
      ],
      source_url: @project_url,
      source_ref: "v#{@version}",
      homepage_url: @project_url
    ]
  end

  # Supply-chain hardening: ignore Hex releases younger than 7 days when
  # resolving dependencies. Needs Hex >= 2.6.0. See README "Contributing".
  defp hex do
    [cooldown: "7d"]
  end

  defp package do
    [
      maintainers: ["Emmanuel Pinault"],
      licenses: ["MIT"],
      links: %{
        "GitHub" => @project_url,
        "Changelog" => "#{@project_url}/blob/master/CHANGELOG.md"
      }
    ]
  end
end
