{
  opts = {
    number = true;
    relativenumber = true;
    swapfile = false;
    clipboard = "unnamedplus";
    signcolumn = "yes";
    shell = "/run/current-system/sw/bin/zsh";
    tabstop = 4;
    shiftwidth = 4;
  };
  files = {
    "ftplugin/go.lua" = {
      localOpts = {
        expandtab = false;
        shiftwidth = 8;
        tabstop = 8;
      };
    };
  };

  lsp.servers = {
    kotlin_lsp = {
      config = {
        cmd = [
          "kotlin-lsp"
          "--stdio"
        ];
        filetypes = [
          "kotlin"
        ];
        root_markers = [
          "settings.gradle.kts"
          "settings.gradle"
          "build.gradle.kts"
          "build.gradle"
          "pom.xml"
          ".git"
        ];
      };
      enable = true;
    };
  };
}
