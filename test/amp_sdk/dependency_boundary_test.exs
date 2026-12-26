defmodule AmpSdk.DependencyBoundaryTest do
  use ExUnit.Case, async: true

  @repo_root Path.expand("../..", __DIR__)
  @forbidden_deps [
    :agent_session_manager,
    :grok_cli_sdk,
    :gemini_cli_sdk,
    :claude_agent_sdk,
    :codex_sdk,
    :inference
  ]

  test "amp_sdk does not declare ASM or sibling SDK deps" do
    assert_forbidden_deps_absent(standalone_deps(), @forbidden_deps)
  end

  test "release metadata targets Amp SDK 0.10.0 on Elixir 1.19" do
    assert Mix.Project.config()[:version] == "0.10.0"
    assert Mix.Project.config()[:elixir] == "~> 1.19"
  end

  test "publish mode selects the current cli_subprocess_core from Hex" do
    assert {:cli_subprocess_core, "~> 0.13.0"} =
             List.keyfind(standalone_deps(), :cli_subprocess_core, 0)
  end

  test "public implementation does not expose raw Execution Plane modules" do
    for path <- Path.wildcard(Path.join(@repo_root, "lib/**/*.ex")) do
      refute File.read!(path) =~ "ExecutionPlane.",
             "raw Execution Plane reference in #{Path.relative_to(path, @repo_root)}"
    end
  end

  defp assert_forbidden_deps_absent(deps, forbidden_deps) when is_list(deps) do
    declared = MapSet.new(Enum.map(deps, &dep_name/1))

    Enum.each(forbidden_deps, fn dep ->
      refute MapSet.member?(declared, dep),
             "amp_sdk must not declare dependency on #{inspect(dep)}"
    end)
  end

  defp dep_name({name, _requirement}), do: name
  defp dep_name({name, _requirement, _opts}), do: name

  defp standalone_deps do
    code =
      "Mix.Project.config()[:deps] |> :erlang.term_to_binary() |> Base.encode64() |> IO.puts()"

    {output, 0} =
      System.cmd(
        "mix",
        ["run", "--no-start", "--no-compile", "--no-deps-check", "-e", code, "--", "hex.build"],
        cd: Path.expand("../..", __DIR__),
        env: [{"MIX_WORKSPACE_OPS_BOOTSTRAP", nil}, {"MIX_EXS", nil}],
        stderr_to_stdout: true
      )

    output |> String.trim() |> Base.decode64!() |> :erlang.binary_to_term()
  end
end
