{ self, inputs, ... }: {
  flake.nixosModules.users = { pkgs, ... }: {
    users.users.zboriv = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      home = "/home/zboriv";
      initialPassword = "12345";
    };
  };
}
