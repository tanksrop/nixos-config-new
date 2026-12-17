{ config, osConfig, lib, ... }:

let
  enabled = osConfig.my.apps.waybar.enable;
in
{
  config = lib.mkIf enabled {
    programs.waybar = {
    enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 42;
        spacing = 8;

        modules-left = [ "niri/workspaces" "custom/media" ];
        modules-center = [ "clock" ];
        modules-right = [ "tray" "pulseaudio" "network" "bluetooth" "cpu" "memory" ];

        clock = {
          format = "{:%a %d %b  •  %H:%M}";
          interval = 1;
        };

        network = {
          format-wifi = "󰖩 {essid}";
          format-ethernet = "󰈀 {ipaddr}";
          format-linked = "󰖰 {ifname}";
          format-disconnected = "󰖮 Disconnected";
          interval = 5;
        };

        pulseaudio = {
          format = "{icon} {volume}%";
          format-muted = "󰝟 Muted";
          format-icons = {
            default = [ "󰖀" "󰕾" "󰕾" "󰕾" ];
          };
          on-click = "pamixer -t";
          scroll-step = 5;
        };

        bluetooth = {
          format = " {status}";
          format-disabled = "󰂠 BT Off";
          format-connected = " {devices}";
          interval = 5;
        };

        cpu = {
          format = " {usage}%";
          interval = 5;
          max-length = 10;
        };

        memory = {
          format = "󰍛 {percentage}%";
          interval = 5;
          max-length = 10;
        };

        "custom/media" = {
          exec = "playerctl metadata --format '{{artist}} — {{title}}' || echo ''";
          interval = 0.5;
          max-length = 55;
          format = " {}";
          on-click = "playerctl play-pause";
          on-click-right = "playerctl next";
          tooltip = true;
          tooltip-format = "{}";
        };

        "niri/workspaces" = {
          format = "{index}";
          format-icons = {
            "1" = "1";
            "2" = "2";
            "3" = "3";
            "4" = "4";
            "5" = "5";
            "6" = "6";
            "7" = "7";
            "8" = "8";
            "9" = "9";
            "10" = "0";
          };
          on-click = "activate";
          format-alt = "{name}";
          persistent-workspaces = {
            "*" = 5;
          };
        };

        tray = {
          icon-size = 20;
          spacing = 6;
        };
      };
    };

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font", "sans-serif";
        font-size: 13px;
        min-height: 0;
        border: none;
      }

      window#waybar {
        background: transparent;
        color: #cdd6f4;
      }

      /* ── Glass panel background ── */
      #window,
      #workspaces,
      #clock,
      #pulseaudio,
      #network,
      #bluetooth,
      #cpu,
      #memory,
      #custom-media,
      #tray {
        background: linear-gradient(180deg,
          rgba(30, 30, 46, 0.75) 0%,
          rgba(24, 24, 37, 0.60) 100%);
        color: #cdd6f4;
        margin: 6px 4px;
        padding: 0 14px;
        border-radius: 12px;
        border: 1px solid rgba(137, 180, 250, 0.08);
        box-shadow:
          0 2px 8px rgba(0, 0, 0, 0.3),
          inset 0 1px 0 rgba(205, 214, 244, 0.04);
        transition: all 0.2s ease;
      }

      /* ── Module hover effect ── */
      #clock:hover,
      #pulseaudio:hover,
      #network:hover,
      #bluetooth:hover,
      #cpu:hover,
      #memory:hover,
      #custom-media:hover,
      #tray:hover {
        background: linear-gradient(180deg,
          rgba(49, 50, 68, 0.80) 0%,
          rgba(39, 39, 58, 0.65) 100%);
        border-color: rgba(137, 180, 250, 0.2);
      }

      /* ── Workspaces ── */
      #workspaces {
        padding: 0 8px;
      }

      #workspaces button {
        color: #585b70;
        padding: 0 10px;
        margin: 4px 2px;
        border-radius: 8px;
        transition: all 0.2s ease;
        background: transparent;
      }

      #workspaces button.active {
        background: rgba(137, 180, 250, 0.2);
        color: #89b4fa;
        box-shadow:
          0 0 8px rgba(137, 180, 250, 0.25),
          inset 0 0 0 1px rgba(137, 180, 250, 0.3);
      }

      #workspaces button.focused {
        background: rgba(166, 227, 162, 0.15);
        color: #a6e3a1;
      }

      #workspaces button:hover {
        background: rgba(137, 180, 250, 0.1);
        color: #bac2de;
      }

      /* ── Media module ── */
      #custom-media {
        color: #a6e3a1;
        font-weight: 500;
      }

      #custom-media:hover {
        color: #94e2d5;
      }

      /* ── Clock ── */
      #clock {
        font-weight: 600;
        font-size: 14px;
      }

      /* ── System icons ── */
      #pulseaudio,
      #network,
      #bluetooth {
        font-size: 14px;
      }

      #cpu,
      #memory {
        font-size: 12px;
      }

      /* ── System module color coding ── */
      #cpu {
        color: #f9e2af;
      }

      #memory {
        color: #f38ba8;
      }

      #network {
        color: #89b4fa;
      }

      #bluetooth {
        color: #89b4fa;
      }

      /* ── Tray ── */
      #tray {
        padding: 0 10px;
      }

      #tray > menuitem > image,
      #tray > tray-icon {
        opacity: 0.7;
      }

      #tray > menuitem:hover > image,
      #tray > menuitem:hover > tray-icon {
        opacity: 1;
      }
    '';
    };
  };
}
