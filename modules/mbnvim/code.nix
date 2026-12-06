{ inputs, ... }:
{
  flake.overlays.lsplinks = final: prev: {
    vimPlugins = prev.vimPlugins // {
      lsplinks = prev.vimUtils.buildVimPlugin {
        pname = "lsplinks-nvim";
        version = inputs.lsplinks-nvim.shortRev or "unstable";
        src = inputs.lsplinks-nvim;
      };
    };
  };
  flake.overlays.nvim-ts-context-commentstring = final: prev: {
    vimPlugins = prev.vimPlugins // {
      nvim-ts-context-commentstring = prev.vimUtils.buildVimPlugin {
        pname = "nvim-ts-context-commentstring";
        version = inputs.nvim-ts-context-commentstring.shortRev or "unstable";
        src = inputs.nvim-ts-context-commentstring;
      };
    };
  };
  perSystem =
    { pkgs, ... }:
    {
      mbnvim = {
        plugins = with pkgs.vimPlugins; [
          # diagnostics
          trouble-nvim
          # formatting
          conform-nvim
          # linting
          nvim-lint
          # debugging
          nvim-dap
          nvim-dap-view
          nvim-dap-virtual-text
          # treesitter
          (pkgs.vimPlugins.nvim-treesitter.withPlugins (grammars: [
            grammars.bash
            grammars.c
            grammars.cmake
            grammars.comment
            grammars.cpp
            grammars.css
            grammars.csv
            grammars.diff
            grammars.dockerfile
            grammars.dot
            grammars.doxygen
            grammars.editorconfig
            grammars.git_config
            grammars.git_rebase
            grammars.gitattributes
            grammars.gitcommit
            grammars.gitignore
            grammars.glsl
            grammars.go
            grammars.gomod
            grammars.gosum
            grammars.gotmpl
            grammars.gowork
            grammars.graphql
            grammars.hcl
            grammars.html
            grammars.http
            grammars.ini
            grammars.javascript
            grammars.jsdoc
            grammars.json
            grammars.json5
            grammars.lua
            grammars.luadoc
            grammars.luap
            grammars.make
            grammars.markdown
            grammars.markdown_inline
            grammars.mermaid
            grammars.nix
            grammars.printf
            grammars.python
            grammars.qmljs
            grammars.query
            grammars.regex
            grammars.requirements
            grammars.sql
            grammars.ssh_config
            grammars.templ
            grammars.terraform
            grammars.toml
            grammars.tsv
            grammars.tsx
            grammars.typescript
            grammars.vim
            grammars.vimdoc
            grammars.xml
            grammars.yaml
            grammars.zsh
          ]))
          # commenting
          comment-nvim
          nvim-ts-context-commentstring
          # lsp
          nvim-lspconfig
          nvim-lsp-file-operations
          lsplinks
          # cmp, snippets
          blink-cmp
          blink-copilot
          luasnip
        ];
      };
    };
}
