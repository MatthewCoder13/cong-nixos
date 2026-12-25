{ self, inputs, ... }: {
  flake.nixosModules.users = { pkgs, ... }: {
    users.users.zboriv = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
        "video"
      ];
      home = "/home/zboriv";
      initialPassword = "12345";
    };
  };
}
