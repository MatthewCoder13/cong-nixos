{ self, inputs, ... }: {
  flake.nixosConfigurations.zboriv-nixos = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.zboriv-nixosConfiguration
      inputs.hjem.nixosModules.default
    ];
  };
}
