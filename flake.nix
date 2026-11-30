{
  description = "Paul's NixOS Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Private Internet Access VPN
    pia.url = "git+https://git.sr.ht/~rprospero/nixos-pia?ref=development";
    pia.inputs.nixpkgs.follows = "nixpkgs";

    # Secret management (not wired in yet; see the sops-nix follow-up)
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Manage flatpaks using Nix
    nix-flatpak.url = "github:gmodena/nix-flatpak";

    firefox-addons.url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
    firefox-addons.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      pia,
      nix-flatpak,
      ...
    }@inputs:
    let
      username = "peejaywk";

      # One NixOS system per host. `hostname` is the machine's real hostname,
      # `dir` the folder under ./hosts. Both NixOS and Home Manager modules
      # receive `inputs`, `hostname` and `username`.
      mkHost =
        {
          hostname,
          dir ? hostname,
          extraModules ? [ ],
        }:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs hostname username; };
          modules = [
            ./hosts/${dir}
            { networking.hostName = hostname; }
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.${username} = import ./users/${username}/home.nix;
                extraSpecialArgs = { inherit inputs hostname username; };
                backupFileExtension = "backup";
              };
            }
          ]
          ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        x220-laptop = mkHost {
          hostname = "x220-laptop";
          dir = "x220";
          extraModules = [
            pia.nixosModule
            nix-flatpak.nixosModules.nix-flatpak
          ];
        };
        homer = mkHost { hostname = "homer"; };
        nixos-desktop = mkHost {
          hostname = "nixos-desktop";
          extraModules = [ nix-flatpak.nixosModules.nix-flatpak ];
        };
      };

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;
    };
}
