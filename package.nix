{ lib, fetchurl, appimageTools }:

appimageTools.wrapType2 rec {
  pname = "ardia";
  version = "0.2.51";

  src = fetchurl {
    url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.AppImage";
    hash = "sha256-X1tofp2+6f7aEAb7ce2RdPaDrrqdZNW7+P+rOrIUyds=";
  };

  meta = with lib; {
    description = "A free, open-source Chromium browser with Arc-style sidebar";
    homepage = "https://github.com/ardia-browser/ardia";
    license = licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    mainProgram = "ardia";
  };
}
