# Migrating to 0.9

Use `amp_sdk ~> 0.10.0` with `cli_subprocess_core ~> 0.13.0`. If you pin
Core directly, update both dependencies together. For applications using
Agent Session Manager, use `agent_session_manager ~> 0.19.0`.

```elixir
{:amp_sdk, "~> 0.10.0"}
```
