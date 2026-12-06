{
  perSystem =
    { pkgs, ... }:
    {
      mbnvim.extraPackages = [
        pkgs.tflint
        pkgs.tofu-ls
      ];
    };
}
