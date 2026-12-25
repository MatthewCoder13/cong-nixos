{ self, inputs, ... }: {
  flake.nixosModules.hjem = {
    hjem.users.zboriv = {
      directory = "/home/zboriv";
    };
  };
}
