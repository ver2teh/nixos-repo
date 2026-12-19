{
  description = "My Nixos";
  inputs = {
    # all nix packages (version unstable)
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    # home manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # hardware
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # flake niri
    niri = {
      url = "github:sodiboo/niri-flake";
    };
    # zen browser
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    # stylix
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # nixvim
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # age/sops
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # secure boot
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
    };
  };
  # ici :
  # - inputs@ capture l'ensemble des inputs dans une variable "inputs"
  # - ajouter dans la ligne d'outputs les nouveaux packages ajoutés en input
  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      niri,
      nixos-hardware,
      zen-browser,
      stylix,
      nixvim,
      sops-nix,
      lanzaboote,
      ...
    }:
    let
      # infos personnelles à écrire dans: ~/.personal-info/local.nix (modèle : local_exemple.nix)
      env = builtins.getEnv;
      sudoUser = env "SUDO_USER";
      realUser = if sudoUser != "" then sudoUser else env "USER";
      customPath = env "PERSONAL_INFO";
      localPath = if customPath != "" then customPath else "/home/${realUser}/.personal-info/local.nix";
      local =
        if realUser == "" && customPath == "" then
          throw "Évaluation pure détectée : ajoute --impure (ou utilise ./rebuild.sh)."
        else if !(builtins.pathExists localPath) then
          throw ''
            Fichier d'infos personnelles introuvable : ${localPath}
            Crée-le à partir du modèle :
              mkdir -p ~/.personal-info && cp local_exemple.nix ~/.personal-info/local.nix
          ''
        else
          import localPath;
    in
    # pour la configuration nixos-home
    {
      nixosConfigurations.nixos-home = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs local; };
        modules = [
          { nixpkgs.hostPlatform = "x86_64-linux"; }
          ./hosts/nixos-home/configuration.nix
          stylix.nixosModules.stylix
          home-manager.nixosModules.home-manager
          niri.nixosModules.niri
          sops-nix.nixosModules.sops
          {
            home-manager = {
              # default config
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs local; };
              sharedModules = [
                sops-nix.homeManagerModules.sops
                nixvim.homeModules.nixvim
              ];
              # emplacement de la config
              users.${local.username} = import ./home/main/home.nix;
              backupFileExtension = "backup";
            };
          }
        ];
      };

      # pour la configuration nixos-laptop
      nixosConfigurations.nixos-laptop = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs local; };
        modules = [
          { nixpkgs.hostPlatform = "x86_64-linux"; }
          ./hosts/nixos-laptop/configuration.nix
          stylix.nixosModules.stylix
          home-manager.nixosModules.home-manager
          niri.nixosModules.niri
          sops-nix.nixosModules.sops
          {
            # default config
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs local; };
              sharedModules = [
                sops-nix.homeManagerModules.sops
                nixvim.homeModules.nixvim
              ];
              # emplacement de la config
              users.${local.username} = import ./home/main/home-laptop.nix;
              backupFileExtension = "backup";
            };
          }
        ];
      };
    };
}
