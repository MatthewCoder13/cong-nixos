{ self, inputs, ... }: {
  flake.nixosModules.zboriv-nixosConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.zboriv-nixosHardware

      self.nixosModules.audio
      self.nixosModules.networking
      self.nixosModules.users
      self.nixosModules.packages
      self.nixosModules.displayManager

      self.nixosModules.hjem
      
      self.nixosModules.hyprland
      self.nixosModules.obs
    ];
    nixpkgs.config.allowUnfree = true;

    boot.loader = {
      grub = {
	      enable = true;
	      device = "nodev";
	      efiSupport = true;
        useOSProber = true;
      };
      efi.canTouchEfiVariables = true;
    };

    time.timeZone = "Europe/Kyiv";
    i18n.defaultLocale = "en_US.UTF-8";

    system.stateVersion = "26.05";

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
  };
}
