{
  disko.devices = {
    disk = {
      main = {
        content = {
          partitions = {
            ESP = {
              content = {
                format = "vfat";
                mountOptions = [ "umask=0077" ];
                mountpoint = "/boot";
                type = "filesystem";
              };
              size = "500M";
              type = "EF00";
            };
            luks = {
              content = {
                content = {
                  format = "ext4";
                  mountpoint = "/";
                  type = "filesystem";
                };
                name = "nixos";
                settings.allowDiscards = true;
                type = "luks";
              };
              size = "100%";
            };
          };
          type = "gpt";
        };
        device = "/dev/nvme0n1";
        type = "disk";
      };
    };
  };
}
