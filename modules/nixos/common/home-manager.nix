{ ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    # Home Manager modules live in modules/home and read enable flags
    # from the NixOS side through osConfig.
    users.ben = { };
  };
}
