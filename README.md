# dadbod-vertica.nvim

**Browse and query Vertica from Vim/Neovim using vim-dadbod.**

![Vertica schema browsing and query results](demo/demo.gif)

- Native Vertica connections through the official vsql client.
- dadbod-ui schema browsing, query buffers, and table helpers.
- Vertica projections exposed through the Indexes helper.

## Install

Requires vim-dadbod, vsql, and Neovim 0.7+ (Vim also supported).

```lua
{
  "clang-engineer/dadbod-vertica.nvim",
  dependencies = { "tpope/vim-dadbod" },
  cmd = { "DB", "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
}
```

See [vsql installation](docs/manual.md#installing-vsql) if the client is missing.

## Quick start

```vim
:DB vertica://dbadmin@localhost:5433/VMart SELECT current_user();
```

For dadbod-ui:

```lua
vim.g.dbs = {
  { name = "Vertica", url = "vertica://dbadmin@localhost:5433/VMart" },
}
```

Run `:DBUIToggle`. Avoid passwords in URLs on shared machines.

[Full manual](docs/manual.md) — installation alternatives, authentication, configuration, and limitations (including the dadbod-ui schema-tree patch).

MIT.
