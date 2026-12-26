if bootstrap = System.get_env("MIX_WORKSPACE_OPS_BOOTSTRAP"), do: Code.require_file(bootstrap)

defmodule AmpSdk.MixProject do
  use Mix.Project

  @app :amp_sdk
  @version "0.9.3"
  @source_url "https://github.com/nshkrdotcom/amp_sdk"
  @homepage_url "https://hex.pm/packages/amp_sdk"
  @docs_url "https://hexdocs.pm/amp_sdk"

  def project do
    [
      app: @app,
      version: @version,
      elixir: "~> 1.19",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      docs: docs(),
      description: description(),
      package: package(),
      name: "AmpSdk",
      source_url: @source_url,
      homepage_url: @homepage_url,
      dialyzer: dialyzer()
    ]
  end

  def application do
    [
      mod: {AmpSdk.Application, []},
      extra_applications: [:logger]
    ]
  end

  def cli do
    [
      preferred_envs: [
        ci: :test
      ]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      cli_subprocess_core_dep(),
      {:jason, "~> 1.4.5"},
      {:zoi, "~> 0.19.0 or ~> 0.20.1"},
      {:ex_doc, "~> 0.40.5", only: :dev, runtime: false},
      {:dialyxir, "~> 1.4.9", only: [:dev, :test], runtime: false},
      {:credo, "~> 1.7.19", only: [:dev, :test], runtime: false},
      {:supertester, "~> 0.6.0", only: :test}
    ]
  end

  defp cli_subprocess_core_dep do
    workspace_dep({:cli_subprocess_core, "~> 0.12.0"})
  end

  defp description do
    "An Elixir SDK for the Amp CLI - programmatic access to Amp's AI coding agent."
  end

  defp docs do
    [
      main: "readme",
      name: "AmpSdk",
      source_ref: "v#{@version}",
      source_url: @source_url,
      homepage_url: @homepage_url,
      assets: %{"assets" => "assets"},
      logo: "assets/amp_sdk.svg",
      extras: [
        {"README.md", title: "Overview", filename: "readme"},
        {"guides/getting-started.md", title: "Getting Started"},
        {"guides/configuration.md", title: "Configuration"},
        {"guides/streaming.md", title: "Streaming"},
        {"guides/permissions.md", title: "Permissions"},
        {"guides/threads.md", title: "Threads"},
        {"guides/error-handling.md", title: "Error Handling"},
        {"guides/testing.md", title: "Testing"},
        {"guides/tools-and-management.md", title: "Tools And Management"},
        {"guides/migrating-to-0.7.md", title: "Migrating to 0.7"},
        {"guides/migrating-to-0.8.md", title: "Migrating to 0.8"},
        {"guides/migrating-to-0.6.md", title: "Migrating to 0.6"},
        {"guides/provider_behavior_manifest.md", title: "Provider Behavior Manifest"},
        {"examples/README.md", title: "Examples", filename: "examples"},
        {"CHANGELOG.md", title: "Changelog"},
        {"LICENSE", title: "License"}
      ],
      groups_for_extras: [
        "Project Overview": ["README.md"],
        Foundations: [
          "guides/getting-started.md",
          "guides/configuration.md",
          "guides/permissions.md"
        ],
        Runtime: [
          "guides/streaming.md",
          "guides/threads.md",
          "guides/tools-and-management.md"
        ],
        Quality: [
          "guides/error-handling.md",
          "guides/testing.md",
          "guides/provider_behavior_manifest.md"
        ],
        Examples: ["examples/README.md"],
        Reference: [
          "guides/migrating-to-0.8.md",
          "guides/migrating-to-0.7.md",
          "guides/migrating-to-0.6.md",
          "CHANGELOG.md",
          "LICENSE"
        ]
      ],
      groups_for_modules: [
        "Core API": [
          AmpSdk,
          AmpSdk.Stream,
          AmpSdk.Threads,
          AmpSdk.Tools,
          AmpSdk.Review,
          AmpSdk.Command
        ],
        Management: [
          AmpSdk.Tasks,
          AmpSdk.Skills,
          AmpSdk.Permissions,
          AmpSdk.MCP,
          AmpSdk.Usage
        ],
        Types: [
          AmpSdk.Types,
          AmpSdk.Types.Options,
          AmpSdk.Types.Permission,
          AmpSdk.Types.SystemMessage,
          AmpSdk.Types.AssistantMessage,
          AmpSdk.Types.AssistantPayload,
          AmpSdk.Types.UserMessage,
          AmpSdk.Types.UserPayload,
          AmpSdk.Types.ResultMessage,
          AmpSdk.Types.ErrorResultMessage,
          AmpSdk.Types.UserInputMessage,
          AmpSdk.Types.TextContent,
          AmpSdk.Types.ToolUseContent,
          AmpSdk.Types.ToolResultContent,
          AmpSdk.Types.ThinkingContent,
          AmpSdk.Types.Usage,
          AmpSdk.Types.MCPServerStatus,
          AmpSdk.Types.ThreadSummary,
          AmpSdk.Types.PermissionRule,
          AmpSdk.Types.MCPServer,
          AmpSdk.Types.MCPStdioServer,
          AmpSdk.Types.MCPHttpServer
        ],
        Infrastructure: [
          AmpSdk.CLI,
          AmpSdk.Runtime.CLI
        ]
      ],
      before_closing_head_tag: &before_closing_head_tag/1,
      before_closing_body_tag: &before_closing_body_tag/1
    ]
  end

  defp before_closing_head_tag(:html) do
    """
    <script defer src="https://cdn.jsdelivr.net/npm/mermaid@10.2.3/dist/mermaid.min.js"></script>
    <script>
      let initialized = false;
      window.addEventListener("exdoc:loaded", () => {
        if (!initialized) {
          mermaid.initialize({
            startOnLoad: false,
            theme: document.body.className.includes("dark") ? "dark" : "default"
          });
          initialized = true;
        }
        let id = 0;
        for (const codeEl of document.querySelectorAll("pre code.mermaid")) {
          const preEl = codeEl.parentElement;
          const graphDefinition = codeEl.textContent;
          const graphEl = document.createElement("div");
          const graphId = "mermaid-graph-" + id++;
          mermaid.render(graphId, graphDefinition).then(({svg, bindFunctions}) => {
            graphEl.innerHTML = svg;
            bindFunctions?.(graphEl);
            preEl.insertAdjacentElement("afterend", graphEl);
            preEl.remove();
          });
        }
      });
    </script>
    """
  end

  defp before_closing_head_tag(:epub), do: ""

  defp before_closing_body_tag(:html), do: ""
  defp before_closing_body_tag(:epub), do: ""

  defp workspace_dep(committed) do
    cond do
      Enum.any?(System.argv(), &(&1 in ["hex.build", "hex.publish"])) ->
        committed

      function_exported?(MixWorkspaceOpsBootstrap, :dep, 2) ->
        apply(MixWorkspaceOpsBootstrap, :dep, [committed, __DIR__])

      "deps" not in Path.split(__DIR__) and
          File.exists?(Path.expand("../cli_subprocess_core/mix.exs", __DIR__)) ->
        {:cli_subprocess_core, path: "../cli_subprocess_core", override: true}

      true ->
        committed
    end
  end

  defp package do
    [
      name: "amp_sdk",
      description: description(),
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url,
        "Hex" => @homepage_url,
        "HexDocs" => @docs_url,
        "Amp" => "https://ampcode.com",
        "License" => "#{@source_url}/blob/main/LICENSE",
        "Changelog" => "#{@source_url}/blob/main/CHANGELOG.md"
      },
      maintainers: ["nshkrdotcom"],
      files: ~w(lib assets mix.exs README.md LICENSE CHANGELOG.md examples guides),
      exclude_patterns: [
        "**/_build/**",
        "**/deps/**",
        "**/doc/**",
        "**/*.beam",
        "**/*.plt",
        "**/*.plt.hash",
        "examples/_output/**"
      ]
    ]
  end

  defp dialyzer do
    [
      plt_add_apps: [:mix, :ex_unit],
      plt_core_path: "priv/plts/core",
      plt_local_path: "priv/plts"
    ]
  end

  defp aliases do
    [
      ci: [
        "format --check-formatted",
        "compile --warnings-as-errors",
        "test",
        "credo --strict",
        "dialyzer"
      ]
    ]
  end
end
