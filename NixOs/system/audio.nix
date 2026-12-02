{
  pkgs,
  ...
}:

let
  # The laptop's internal microphone is a Realtek ALC269VC. On boot the codec
  # comes up with both "Internal Mic Boost" and "Capture" at their maximum
  # (+30 dB each), i.e. roughly 60 dB of analog gain on a tiny internal mic.
  # That turns the mic's own noise floor into a loud hiss.
  #
  # Pin the boost to 0 dB and the capture level to 0 dB, and pick the card by
  # codec name so this keeps working if the ALSA card index changes.
  micGainFix = pkgs.writeShellApplication {
    name = "mic-gain-fix";
    runtimeInputs = with pkgs; [
      alsa-utils
      coreutils
      gnugrep
    ];
    text = ''
      set -eu

      # The sound card may take a moment to show up during boot.
      for _ in $(seq 1 40); do
        for codec in /proc/asound/card*/codec#*; do
          [ -e "$codec" ] || continue

          if grep -q 'Realtek ALC269VC' "$codec"; then
            card="''${codec#/proc/asound/card}"
            card="''${card%%/*}"

            if amixer -c "$card" sset 'Internal Mic Boost' 0 >/dev/null 2>&1; then
              amixer -c "$card" sset 'Capture' 0dB >/dev/null 2>&1 \
                || amixer -c "$card" sset 'Capture' 36% >/dev/null 2>&1 \
                || true
              amixer -c "$card" sset 'Capture' unmute >/dev/null 2>&1 || true
              echo "Applied sane microphone gain on card $card"
              exit 0
            fi
          fi
        done

        sleep 0.5
      done

      echo "Could not find the ALC269VC microphone card" >&2
      exit 1
    '';
  };
in
{
  # Provide alsamixer/amixer so the levels can be inspected and adjusted.
  environment.systemPackages = with pkgs; [
    alsa-utils
  ];

  # By default PipeWire/WirePlumber drive the ALSA "Capture" mixer from the
  # software volume, which would undo the levels set below. Use software
  # volume/mute for the internal microphone source only, leaving playback and
  # other hardware mixer controls on this card managed normally.
  services.pipewire.wireplumber.extraConfig."10-mic-soft-mixer" = {
    "monitor.alsa.rules" = [
      {
        matches = [
          { "node.name" = "~alsa_input.*pci-0000_03_00.6.*"; }
        ];
        actions = {
          "update-props" = {
            "api.alsa.soft-mixer" = true;
          };
        };
      }
    ];
  };

  # Apply the sane gain once the sound card is available at boot.
  systemd.services.mic-gain = {
    description = "Apply sane gain settings to the internal microphone";
    wantedBy = [ "multi-user.target" ];
    after = [ "sound.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${micGainFix}/bin/mic-gain-fix";
    };
  };
}
