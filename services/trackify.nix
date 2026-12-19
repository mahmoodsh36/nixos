{ inputs, ... }:

let
  constants = import ../lib/constants.nix;
in
{
  imports = [ inputs.trackify.nixosModules.default ];

  # secrets come from the env at (impure) build time, like the others in network.nix
  services.trackify = {
    domain = "trackify.${constants.mydomain}";
    secretKey = builtins.getEnv "TRACKIFY_SECRET_KEY";
    spotify.clientId = builtins.getEnv "SPOTIFY_CLIENT_ID";
    spotify.clientSecret = builtins.getEnv "SPOTIFY_CLIENT_SECRET";
    discogs.apiKey = builtins.getEnv "DISCOGS_API_KEY";
    discogs.apiSecret = builtins.getEnv "DISCOGS_API_SECRET";
  };
}
