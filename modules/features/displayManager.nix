{ self, inputs, ... }: {
  flake.nixosModules.displayManager = { pkgs, ... }: {
    services.displayManager = {
      sddm = {
        enable = true;
        wayland.enable = true;
      };
    };
  };
}
