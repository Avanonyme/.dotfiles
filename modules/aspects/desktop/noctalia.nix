{den, inputs, ...}:
{
  flake-file.inputs.noctalia= {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.desktop.noctalia = {
    includes = [
      den.aspects.desktop.niri
      den.aspects.desktop.noctalia-greeter
      ];

    nixos = { host, pkgs, ... }: {
     # imports = [ inputs.noctalia.nixosModules.default ];

      # Additional packages that complement Noctalia
      environment.systemPackages = with pkgs; [
        inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
        brightnessctl
        playerctl
        pamixer
        libnotify
      ];
    };

    # per-user
    homeManager = { user, ... }: {
      imports = [ inputs.noctalia.homeModules.default ];
      
      
      programs.noctalia = {
        enable = true;
        recommendedServices.enable = true;
        settings = builtins.fromJSON (builtins.readFile ./../../.config/noctalia.json);

      };
    };
  };
}
