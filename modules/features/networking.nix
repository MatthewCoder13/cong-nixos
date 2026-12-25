{ self, inputs, ... }: {
  flake.nixosModules.networking = { pkgs, ... }: {
    networking = {
      hostName = "zboriv-nixos";
      networkmanager.enable = true;
    };
  };
}
