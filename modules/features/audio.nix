{ self, inputs, ... }: {
  flake.nixosModules.audio = { pkgs, ... }: {
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;

      extraConfig.pipewire."99-echo-cancel" = {
        "context.modules" = [
          {
            name = "libpipewire-module-echo-cancel";
            args = {
              "library.name" = "aec/libspa-aec-webrtc";
              "monitor.mode" = true;
              "source.props" = {
                "node.name" = "echo-cancel-source";
                "node.description" = "Echo-Cancel Source";
              };
              "sink.props" = {
                "node.name" = "echo-cancel-monitor";
                "node.description" = "Echo-Cancel Monitor";
              };
            };
          }
        ];
      };

      extraConfig.pipewire."99-obs-virtual" = {
        "context.objects" = [
          {
            factory = "adapter";
            args = {
              "factory.name" = "support.null-audio-sink";
              "node.name" = "OBS";
              "node.description" = "OBS";
              "media.class" = "Audio/Duplex";
              "audio.position" = "FL,FR";
            };
          }
        ];
      };
    };
    environment.systemPackages = with pkgs; [
      pwvucontrol
    ];
  };
}
