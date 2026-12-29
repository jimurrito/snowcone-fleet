{
  system = {
    hostName = "rome";
    userName = "colin"; # Defaults to "user"
    userPwd = "snowcone"; # Initial password for user
    gpu = "intel"; # [nvidia|amd|intel|none]; defaults to none
    timeZone = "America/Chicago"; # Ex: [America/Chicago]
    storage = {
      media = {
        path = "/nas";
        device = {
          fsType = "xfs";
          source = "/dev/disk/by-uuid/d363472b-b598-48ea-9749-8c25a2ee0b78";
        };
      };
      downloads = {
        path = "/nas/downloads";
        device = null;
      };
    };
  };
  #
  apps = {
    # media server
    mediaApp = "jellyfin"; # [plex|jellyfin|both]
    # media trackers (*arr stack)
    trackers = true;
    downloader = {
      qBittorrent.enable = true;
      wireGuard = {
        enable = false;
        configFile = ../../secrets/rome.wgconf.age;
      };
    };
    # nginx config
    nginx = {
      enable = false;
    };
    # SMB config
    smb = {
      enable = false;
    };
    # NFS config
    nfs = {
      enable = false;
    };
    # Sandbox VM (qkqemu?)
    sandbox = {
      enable = false;
    };
    # Docker config
    docker = {
      enable = false;
    };
  };
}
