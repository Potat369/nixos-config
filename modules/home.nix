{
  pkgs,
  config,
  osConfig,
  ...
}:
{
  home = {
    username = "potat369";
    stateVersion = osConfig.system.stateVersion;
    homeDirectory = "/home/potat369";

    file."dev/tmodloader".source =
      config.lib.file.mkOutOfStoreSymlink /home/potat369/.local/share/Terraria/tModLoader/ModSources;

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      hyprcursor.enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Original-Classic";
      dotIcons.enable = false;
      size = 16;
    };
    preferXdgDirectories = true;
  };

  programs = {
    tealdeer = {
      enable = true;
      enableAutoUpdates = true;
    };

    rofi = {
      enable = true;
      theme = "Arc-Dark";
      plugins = with pkgs; [ rofi-calc ];
      settings = {
        drun-match-fields = "name";
        show-icons = true;
      };
    };
  };

  services = {
    syncthing.enable = true;
    hypridle = {
      enable = true;

      settings = {
        general = {
          after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\"})'";
          ignore_dbus_inhibit = false;
        };

        listener = [
          {
            timeout = 300;
            on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"off\"})'";
            on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\"})'";
          }
        ];
      };
    };

    dunst = {
      enable = true;
      settings = {
        global = {
          separator_height = 4;
          padding = 4;
          horizontal_padding = 4;
          font = "DejaVuSansM Nerd Font 12";
          corner_radius = 4;
          progress_bar_corner_radius = 4;
          offset = "(8, 8)";
          width = "(0, 1080)";
          frame_width = 0;
        };
        urgency_low = {
          background = "#0d0c0c";
          foreground = "#a6a69c";
          highlight = "#7a8382";
          frame_color = "#00000000";
          timeout = 3;
        };
        urgency_normal = {
          background = "#0d0c0c";
          foreground = "#c5c9c5";
          highlight = "#c5c9c5";
          frame_color = "#00000000";
          timeout = 3;
          override_pause_level = 30;
        };
        urgency_critical = {
          background = "#0d0c0c";
          foreground = "#c4746e";
          highlight = "#c4746e";
          frame_color = "#00000000";
          timeout = 300;
          override_pause_level = 60;
        };
      };
    };
  };

  xdg.userDirs.enable = true;

  xdg.configFile."hypr/hyprsunset.conf".text = # hyprlang
    ''
      max-gamma = 150

      profile {
          time = 7:30
          temperature = 6000
          identity = true
      }

      profile {
          time = 21:00
          temperature = 5000
          gamma = 0.9
      }     

      profile {
          time = 22:00
          temperature = 4000
          gamma = 0.8
      }     

      profile {
        time = 0:00
        temperature = 4000
        gamma = 0.7
      }
    '';
}
