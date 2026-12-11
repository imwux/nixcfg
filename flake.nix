{
    description = "NixOS Configuration by WuX";

    inputs = {
        # nixpkgs
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

        # Home manager
        home-manager.url = "github:nix-community/home-manager/release-26.11";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";

        # Impermanence
        impermanence.url = "github:nix-community/impermanence";

        # Lanzaboote (Secure Boot)
        lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
        lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

        # NixOS Private Configuration
        nixcfg-private.url = "git+ssh://git@github.com/imwux/nixcfg-private.git?ref=main";
        nixcfg-private.inputs.nixpkgs.follows = "nixpkgs";
        nixcfg-private.inputs.home-manager.follows = "home-manager";

        # Atlas NPU Setup
        amd-xdna-nix.url = "github:michnicki/amd-xdna-nix";
        fastflowlm-nix = {
            url = "github:michnicki/fastflowlm-nix";
            inputs.amd-xdna.follows = "amd-xdna-nix";
        };
    };

    outputs =
        { self, ... }@inputs:
        let
            mkSystem = import ./mksystem.nix {
                inherit inputs;
                inherit (self) outputs;
            };
        in
        {
            overlays = import ./overlays.nix { inherit inputs; };

            config.common = import ./config/common.nix;

            nixosConfigurations.HQ = mkSystem {
                id = "hq";
                name = "HQ";
                system = "x86_64-linux";
            };
            nixosConfigurations.Atlas = mkSystem {
                id = "atlas";
                name = "Atlas";
                system = "x86_64-linux";
            };
        };
}
