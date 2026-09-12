{
  config,
  pkgs,
  ...
}: {
  users.users.mimir = {
    isNormalUser = true;
    description = "mimir";
    extraGroups = ["networkmanager" "wheel" "libvirtd" "kvm" "docker"];
    packages = with pkgs; [kdePackages.kate];
  };
}
