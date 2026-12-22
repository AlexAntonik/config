{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.hardwareAliases;
in
{
  options.services.hardwareAliases = {
    enable = lib.mkEnableOption "hardware toggle alias scripts (keyboard backlight, screen, touchpad)";

    keyboardLightID = lib.mkOption {
      type = lib.types.str;
      description = "brightnessctl device name of the keyboard backlight";
    };

    screenOffLightID = lib.mkOption {
      type = lib.types.str;
      description = "brightnessctl device name lit while the screen is off";
    };

    touchpadDeviceID = lib.mkOption {
      type = lib.types.str;
      description = "libinput device identifier as shown by hyprctl devices";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      (pkgs.writeShellApplication {
        name = "kbd_backlight_off";
        runtimeInputs = [
          pkgs.brightnessctl
          pkgs.coreutils
        ];
        text = ''
          KBD=${lib.escapeShellArg cfg.keyboardLightID}

          runtime_dir="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
          export XDG_RUNTIME_DIR="$runtime_dir"

          level_file="$XDG_RUNTIME_DIR/kbd-backlight.level"

          current=$(brightnessctl -d "$KBD" g)

          if [ "$current" -gt 0 ]; then
            printf "%s" "$current" >"$level_file"
            brightnessctl -d "$KBD" s 0
          fi
        '';
      })

      (pkgs.writeShellApplication {
        name = "kbd_backlight_on";
        runtimeInputs = [
          pkgs.brightnessctl
          pkgs.coreutils
        ];
        text = ''
          KBD=${lib.escapeShellArg cfg.keyboardLightID}

          runtime_dir="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
          export XDG_RUNTIME_DIR="$runtime_dir"

          level_file="$XDG_RUNTIME_DIR/kbd-backlight.level"

          current=$(brightnessctl -d "$KBD" g)

          if [ "$current" -eq 0 ]; then
            if [ -f "$level_file" ]; then
              saved=$(cat "$level_file")
            else
              saved=3
            fi
            brightnessctl -d "$KBD" s "$saved"
          fi
        '';
      })

      (pkgs.writeShellApplication {
        name = "screen_off";
        runtimeInputs = [
          pkgs.brightnessctl
          pkgs.noctalia
        ];
        text = ''
          brightnessctl -d ${lib.escapeShellArg cfg.screenOffLightID} s 100
          noctalia msg dpms-off
        '';
      })

      (pkgs.writeShellApplication {
        name = "screen_on";
        runtimeInputs = [
          pkgs.brightnessctl
          pkgs.noctalia
        ];
        text = ''
          brightnessctl -d ${lib.escapeShellArg cfg.screenOffLightID} s 0
          noctalia msg dpms-on
        '';
      })

      (pkgs.writeShellApplication {
        name = "toggle_touchpad";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.hyprland
          pkgs.libnotify
        ];
        text = ''
          HYPRLAND_DEVICE=${lib.escapeShellArg (builtins.toJSON cfg.touchpadDeviceID)}

          runtime_dir="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
          export XDG_RUNTIME_DIR="$runtime_dir"

          status_file="$XDG_RUNTIME_DIR/touchpad.status"

          enable_touchpad() {
            printf "true" >"$status_file"
            notify-send -i input-touchpad-on "Touchpad Enabled"
            hyprctl eval "hl.device({name = $HYPRLAND_DEVICE, enabled = true })"
          }

          disable_touchpad() {
            printf "false" >"$status_file"
            notify-send -i input-touchpad-off "Touchpad Disabled"
            hyprctl eval "hl.device({name = $HYPRLAND_DEVICE, enabled = false })"
          }

          if [ ! -f "$status_file" ]; then
            enable_touchpad
          elif [ "$(cat "$status_file")" = "true" ]; then
            disable_touchpad
          elif [ "$(cat "$status_file")" = "false" ]; then
            enable_touchpad
          fi
        '';
      })
    ];
  };
}
