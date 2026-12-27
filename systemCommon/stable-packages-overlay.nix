# Pin selected packages to nixpkgs-stable: unstable currently fails local
# Darwin links with cctools ld (Trace/BPT trap) for these dependency trees.
inputs: final: prev:
let
  stable = inputs.nixpkgs-stable.legacyPackages.${prev.stdenv.hostPlatform.system};
in
{
  # unstable: python3.14-rubicon-objc check phase
  maestral = stable.maestral;
  # unstable: geos (postgis dependency) fails to build on darwin
  postgresql = stable.postgresql;
  postgresqlPackages = stable.postgresqlPackages;
  # unstable: wezterm fails to build (cargo error)
  wezterm = stable.wezterm;
  # unstable: microsoft-gsl (telegram-desktop dependency) fails to build
  telegram-desktop = stable.telegram-desktop;
}
