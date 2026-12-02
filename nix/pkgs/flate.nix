{
  lib,
  buildGo127Module,
  fetchFromGitHub,
  nix-update-script,
}:

buildGo127Module rec {
  pname = "flate";
  version = "0.8.1";

  src = fetchFromGitHub {
    owner = "home-operations";
    repo = "flate";
    tag = "v${version}";
    hash = "sha256-PPGsnnIznY9i/g0BdW+rcqMLmCM6qgtRTIz8dU+v/OQ=";
  };

  subPackages = [ "cmd/flate" ];

  vendorHash = "sha256-D9YXzrOkcdam4qG6uiYOoPMGHj1ZD08ST49OiguObkU=";

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A Flux resource validator and inflator";
    homepage = "https://github.com/home-operations/flate";
    license = lib.licenses.agpl3Only;
    mainProgram = "flate";
    platforms = lib.platforms.unix;
  };
}
