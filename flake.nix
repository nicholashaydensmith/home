{
  description = "Nicholas's home: dotfiles and user packages for prism and the M1 (Home Manager)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      home = system: homeDirectory:
        home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system};
          modules = [
            ./home.nix
            { home = { username = "nicholassmith"; inherit homeDirectory; }; }
          ];
        };
    in
    {
      # `home-manager switch --flake ~/src/home` picks the one named user@hostname.
      homeConfigurations = {
        "nicholassmith@prism" = home "x86_64-linux" "/home/nicholassmith";
        "nicholassmith@m1" = home "aarch64-darwin" "/Users/nicholassmith";
      };
    };
}
