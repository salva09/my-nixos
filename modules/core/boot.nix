{ ... }:

{
  boot = {
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
      "vt.global_cursor_default=0"
    ];

    kernelModules = [ "ntsync" ];

    loader = {
      systemd-boot = {
        enable = true;
        consoleMode = "keep";
        configurationLimit = 5;
      };
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };

    consoleLogLevel = 0;

    plymouth = {
      enable = true;
      theme = "bgrt";
    };
  };
}
