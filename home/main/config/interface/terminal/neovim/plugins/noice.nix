{ ... }:
{
  programs.nixvim.plugins = {
    noice = {
      enable = true;
      settings = {
        lsp = {
          override = {
            "vim.lsp.util.convert_input_to_markdown_lines" = true;
            "vim.lsp.util.stylize_markdown" = true;
          };
          hover.enabled = true;
          signature.enabled = false; # déjà géré par blink.cmp (signature.enabled)
          progress.enabled = true;
        };
        presets = {
          bottom_search = true;
          command_palette = true;
          long_message_to_split = true;
          lsp_doc_border = true;
        };
        cmdline.view = "cmdline_popup";
        routes = [
          {
            filter = {
              event = "msg_show";
              kind = "";
              find = "written";
            };
            opts.skip = true;
          }
        ];
      };
    };
    notify.enable = true;
  };
}
