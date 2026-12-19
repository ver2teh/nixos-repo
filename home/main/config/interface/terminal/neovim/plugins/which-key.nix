{ ... }:
{
  programs.nixvim.plugins.which-key = {
    enable = true;
    settings.spec = [
      {
        __unkeyed-1 = "<leader>f";
        group = "Find";
      }
      {
        __unkeyed-1 = "<leader>g";
        group = "Git";
      }
      {
        __unkeyed-1 = "<leader>c";
        group = "Code";
      }
      {
        __unkeyed-1 = "<leader>t";
        group = "Toggle";
      }
      {
        __unkeyed-1 = "<localleader>l";
        group = "VimTeX";
        cond.__raw = "function() return vim.bo.filetype == 'tex' end";
      }
    ];
  };
}
