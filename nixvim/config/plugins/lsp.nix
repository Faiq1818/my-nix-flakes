{
  plugins = {
    lsp = {
      enable = true;
      inlayHints = false;
      servers = {
        gopls.enable = true;
        ts_ls.enable = true;
        html.enable = true;
        cssls.enable = true;
        tailwindcss.enable = true;
        nil_ls.enable = true;
        ty.enable = true;
        vue_ls.enable = true;
        lua_ls.enable = true;
        postgres_lsp.enable = true;
        yamlls.enable = true;
        jsonls.enable = true;
        jdtls.enable = true;
        texlab.enable = true;
        rust_analyzer.enable = true;
      };
      keymaps = {
        diagnostic = {
          "<leader>ln" = "goto_next";
          "<leader>lp" = "goto_prev";
          "<leader>le" = "open_float";
        };
        lspBuf = {
          "<leader>lh" = "hover";
          "<leader>lf" = "format";
          "<leader>lr" = "references";
          "<leader>lR" = "rename";
          "<leader>la" = "code_action";
          "<leader>ld" = "definition";
          "<leader>li" = "implementation";
          "<leader>lt" = "type_definition";
        };
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>lj";
      action.__raw = ''
        function()
          vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end
      '';
      options = {
        silent = true;
        desc = "Toggle Inlay Hints";
      };
    }
  ];
}
