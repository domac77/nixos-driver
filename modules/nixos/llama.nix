{
  flake.nixosModules.llama = { pkgs, ... }: {
    # services.llama-cpp = {
    #   enable = true;
    #   package = pkgs.llama-cpp-sycl;
    # };

    environment.systemPackages = [ pkgs.llama-cpp-sycl ];
  };
}
