{ self, inputs, ... }: {
  flake.nixosModules.packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vim
      fastfetch
      resources

      firefox
    ];

    programs.nix-ld.enable = true;
    programs.zoom-us.enable = true;
  };
}
