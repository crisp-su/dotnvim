{ pkgs, lib, ... }:

{
  extraPackagesAfter = with pkgs; [
    oxfmt
    deno
    prettierd
    mdformat
  ];

  plugins.lsp.servers.markdown_oxide = {
    enable = true;
    packageFallback = true;
  };

  plugins.conform-nvim.settings.formatters_by_ft.markdown = lib.nixvim.mkRaw /* lua */ ''
    function()
      local picked = Utils.formatter.pick({ 'oxfmt', 'deno_fmt', 'prettierd', 'mdformat' })
      table.insert(picked, 'injected')
      return picked
    end
  '';
}
