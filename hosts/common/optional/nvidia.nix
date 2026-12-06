{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  # Import profile for NVIDIA GPUs
  imports = [
    inputs.hardware.nixosModules.common-gpu-nvidia
  ];

  # Add "nvidia" video driver for NVIDIA GPUs
  services.xserver.videoDrivers = [ "nvidia" ];

  # Allow unfree NVIDIA packages
  nixpkgs.config.allowUnfreePackages = [
    "nvidia-x11"
    "nvidia-settings"
    "nvidia-persistenced"
  ];

  # Disable "nvidia-offload" as one will be provided on our own
  hardware.nvidia.prime.offload.enableOffloadCmd = lib.mkForce false;

  # Provide "nvidia-offload" to render some applications on NVIDIA GPUs
  environment.systemPackages = [
    (pkgs.writeShellScriptBin config.hardware.nvidia.prime.offload.offloadCmdMainProgram ''
      export __NV_PRIME_RENDER_OFFLOAD=1
      export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
      export __GLX_VENDOR_LIBRARY_NAME=nvidia
      export __VK_LAYER_NV_optimus=NVIDIA_only
      export VK_ICD_FILENAMES=${config.hardware.nvidia.package}/share/vulkan/icd.d/nvidia_icd.json
      exec "$@"
    '')
  ];
}
