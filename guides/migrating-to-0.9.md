# Migrating to 0.9

Use `amp_sdk ~> 0.9.3` with `cli_subprocess_core ~> 0.12.0`. If you pin
Core directly, update both dependencies together. For applications using
Agent Session Manager, use `agent_session_manager ~> 0.18.0`.

```elixir
{:amp_sdk, "~> 0.9.3"}
```
