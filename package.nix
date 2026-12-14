{ lib, fetchurl, appimageTools, ... }:

let
  pname = "ardia";
  version = "0.2.51";
  src = fetchurl {
    url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.AppImage";
    hash = "sha256-X1tofp2+6f7aEAb7ce2RdPaDrrqdZNW7+P+rOrIUyds=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    # Install all desktop entries (main is visible; settings/import/little are NoDisplay=true
    # and are launched from within the running browser)
    for f in ${appimageContents}/share/applications/*.desktop; do
      install -m 444 -D "$f" "$out/share/applications/$(basename "$f")"
    done

    # AppImage entries use Exec=AppRun; point them at the wrapped binary instead
    substituteInPlace $out/share/applications/*.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=ardia'

    # Icon: use the hicolor-sorted copy so the declared 256x256 size is accurate
    install -m 444 -D ${appimageContents}/share/icons/hicolor/256x256/apps/ardia.png \
      $out/share/icons/hicolor/256x256/apps/ardia.png
  '';

  meta = with lib; {
    description = "Free, open-source Chromium browser with Arc's sidebar, Dia's polish, uBlock Origin, and a CLI for your own agents.";
    homepage = "https://github.com/ardia-browser/ardia";
    license = licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    mainProgram = "ardia";
  };
}
