# This file defines overlays
{ inputs, ... }:
{
  # This one brings our custom packages from the 'pkgs' directory
  additions =
    final: _prev:
    import ../pkgs {
      inherit inputs;
      inherit (final) pkgs;
    };

  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifications = final: _prev: {
    llm-agents = inputs.llm-agents.packages."${final.stdenv.hostPlatform.system}";
    spicetifyPackages = inputs.spicetify.legacyPackages.${final.stdenv.hostPlatform.system};
    pi-web = inputs.pi-web.packages."${final.stdenv.hostPlatform.system}".default;
    pi = inputs.pi.packages."${final.stdenv.hostPlatform.system}".default;

    # example = prev.example.overrideAttrs (oldAttrs: rec {
    # ...
    # });
  };

  # When applied, the unstable nixpkgs set (declared in the flake inputs) will
  # be accessible through 'pkgs.stable'
  stable-packages = final: _prev: {
    stable = import inputs.nixpkgs-stable {
      inherit (final) system;
      config.allowUnfree = true;
    };
    previous = import inputs.nixpkgs-previous {
      inherit (final) system;
      config.allowUnfree = true;
    };
  };
}
