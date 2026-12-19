# commande automatiques (lancement sur event)
{ ... }:

{
  programs.nixvim = {
    autoGroups.user.clear = true;

    # clignotement visuel quand du texte est copié
    autoCmd = [
      {
        event = "TextYankPost";
        group = "user";
        desc = "Surligne le texte copié";
        callback.__raw = "function() vim.hl.hl_op() end";
      }
      # active la correction de texte sur les documents markdown
      {
        event = "FileType";
        group = "user";
        pattern = [
          "markdown"
          "rmd"
          "tex"
        ];
        desc = "Correcteur orthographique pour les fichiers texte";
        callback.__raw = "function() vim.wo.spell = true end";
      }
      # cache les symboles de formatage
      # {
      #   event = "FileType";
      #   group = "user";
      #   pattern = [
      #     "markdown"
      #     "rmd"
      #   ];
      #   desc = "Markdown : syntaxe + conceal";
      #   callback.__raw = ''
      #     function()
      #       vim.bo.syntax = "markdown"
      #       vim.wo.conceallevel = 2
      #     end
      #   '';
      # }
    ];
  };
}
