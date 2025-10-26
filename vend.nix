{
  stdenv,
  fetchFromGitHub,
  ecl,
  writeText,
}:

ecl.buildASDFSystem rec {
  pname = "vend";
  version = "0.3.1";
  src = fetchFromGitHub {
    owner = "fosskers";
    repo = "vend";
    rev = "f2d0259f10d27ee0c8d30cf42a390e4e7c7a84f1";
    sha256 = "sha256-k0tbmnlgr2/dj0fuWoCKuVk0WI30Ra2/iYJu5tXP9eA=";
  };
  
  nativeBuildInputs = [ ecl ];
  
  buildPhase = ''
    runHook preBuild

    export HOME=$(pwd)

    ecl --load build.lisp

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin/
    mv vend $out/bin/

    runHook postInstall
  '';
}
