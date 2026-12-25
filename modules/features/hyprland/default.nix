{ self, inputs, ... }: {
  flake.nixosModules.hyprland = { pkgs, ... }: {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
    };

    hjem.users.zboriv.xdg.config.files = {
      "hypr/hyprland.lua".source = ./hyprland.lua;
    };
  };
}
