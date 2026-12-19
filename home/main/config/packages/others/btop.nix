{
  pkgs,
  lib,
  osConfig,
  ...
}:
let
  hasNvidia = builtins.elem "nvidia" (osConfig.services.xserver.videoDrivers or [ ]);

  presets =
    if hasNvidia then
      "cpu:0:default,mem:0:default,proc:0:default cpu:0:default,gpu0:0:default,mem:0:default,proc:0:default"
    else
      "cpu:0:default,mem:0:default,proc:0:default";

  # boîtes affichées au démarrage
  shownBoxes = if hasNvidia then "cpu gpu0 mem proc" else "cpu mem proc";

  gpuConfig = lib.optionalString hasNvidia ''
    shown_gpus = "nvidia"
    show_gpu_info = "Off"
  '';
in
{
  programs.btop = {
    enable = true;
    package = if hasNvidia then pkgs.btop.override { cudaSupport = true; } else pkgs.btop;

    extraConfig = ''
      # --- Apparence ---
      theme_background = False
      rounded_corners = True
      graph_symbol = "braille"
      clock_format = "%H:%M"
      show_uptime = True
      show_battery = True
      show_cpu_freq = True

      # --- Comportement ---
      vim_keys = True
      update_ms = 500
      background_update = True
      base_10_sizes = False

      # --- Boîtes affichées : CPU, mémoire, processus (pas de réseau ni de disques) ---
      # presets = "${presets}"
      # shown_boxes = "cpu mem proc disks"
      # show_disks = False

      # --- Liste des processus ---
      proc_sorting = "memory"
      proc_tree = False
      # additionne les processus enfants dans le parent : un navigateur = une seule ligne
      # avec la consommation totale de tous ses onglets
      proc_aggregate = True
      # masque les threads du noyau (kworker, ksoftirqd...)
      proc_filter_kernel = True
      proc_per_core = False
      proc_colors = True
      proc_gradient = True
      presets = "${presets}"
      shown_boxes = "${shownBoxes}"
      show_disks = False
      ${gpuConfig}
    '';
  };
}
