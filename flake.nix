{
  description = "密米尔的要塞";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    cachyos = {
      url = "github:xddxdd/nix-cachyos-kernel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    winapps = {
      url = "github:winapps-org/winapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    winapps,
    cachyos,
    hermes-agent,
  } @ inputs: {
    nixosConfigurations."nixos" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs winapps;};
      modules = [
        ./configuration.nix

        # 这是一个新加的模块，功能就是安装 winapps
        ({pkgs, ...}: {
          nixpkgs.overlays = [
            cachyos.overlays.default
          ];

          environment.systemPackages = [
            winapps.packages."${pkgs.system}".winapps
            # 如果需要托盘图标，取消下一行注释：
            winapps.packages."${pkgs.system}".winapps-launcher
            hermes-agent.packages.${pkgs.system}.default
            hermes-agent.packages.${pkgs.system}.desktop
          ];
        })
      ];
    };
  };
}
