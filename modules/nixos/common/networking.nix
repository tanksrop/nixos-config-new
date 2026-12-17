{
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/London";
  services.avahi = {
    enable = true;
    nssmdns4 = true;

    # Override legacy options still set (mkDefault) by the nixpkgs Sunshine
    # module, which trigger evaluation warnings. Configure publishing through
    # the current settings interface instead.
    publish.enable = null;
    publish.userServices = null;

    settings.publish = {
      "disable-publishing" = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
    };
  };
}
