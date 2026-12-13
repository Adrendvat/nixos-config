{
  description = "Nixos system configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgsNinex.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz";
    qylock.url = "github:Darkkal44/qylock";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgsNinex";
    };
  };

  outputs = { self, nixpkgs, home-manager, nixos-hardware, qylock, ... }: {
    nixosConfigurations.nacht = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
	nixos-hardware.nixosModules.lenovo-thinkpad-t490s

	qylock.nixosModules.default
	({ pkgs, ...}: {
	  services.displayManager.sddm.enable = true;
          services.displayManager.sddm.wayland.enable = true;

          programs.qylock = {
            enable = true;
            theme = "clockwork/orbital";  
	    themeOptions = {
	      clockwork.orbital = { enableWindup = false; };
	    };
	  };
	})

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.ausr = import ./home.nix;
            backupFileExtension = "backup";
          };
        }
      ];
    };
  };
}
