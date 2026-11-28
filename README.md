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

## Table helpers

Expanding a table in the dadbod-ui tree exposes the same helper menu you get for PostgreSQL — `List`, `Columns`, `Primary Keys`, `Indexes`, `References`, `Foreign Keys` — but wired to Vertica's catalog. Since Vertica has no traditional indexes, `Indexes` surfaces `v_catalog.projections` instead:

![The Indexes helper listing a table's Vertica projections](demo/projections.png)


## Configuration

```lua
require("dadbod-vertica").setup({
  vsql = "vsql",  -- absolute path if vsql is not on $PATH
})
```

Or set it directly via vimscript:

```vim
let g:dadbod_vertica_vsql = '/opt/vertica/bin/vsql'
```


## Authentication

Pick one of:

| Method | Notes |
|--------|-------|
| `vertica://user:password@host/db` URL | Simplest. Password ends up in `ps` output — fine for local/throwaway, avoid for shared machines |
| `VSQL_PASSWORD` env var | Set in your shell rc. Single password for all connections |
| vsql interactive prompt | Works for `:DB <url>` interactive mode; will hang on non-interactive query buffers |

URL credentials win over env vars.


[Full manual](docs/manual.md) — installation alternatives, authentication, configuration, and limitations (including the dadbod-ui schema-tree patch).

MIT.
