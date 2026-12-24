{ lib, stdenv, fetchurl, appimageTools, appimage-run, makeWrapper }:

let
  pname = "ardia";
  version = "0.2.53";
  src = fetchurl {
    url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.AppImage";
    hash = "sha256-T2Es2dC10pKRKSpzma/gT0YNnaSuyxguOb3vap9m590=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };

  meta = with lib; {
    description = "Free, open-source Chromium browser with Arc's sidebar, Dia's polish, uBlock Origin, and a CLI for your own agents.";
    homepage = "https://github.com/ardia-browser/ardia";
    license = licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    mainProgram = "ardia";
  };
in {
  # Regular build: sandboxed wrapType2 FHS env with desktop integration.
  # This is the default.
  ardia = appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      for f in ${appimageContents}/share/applications/*.desktop; do
        install -m 444 -D "$f" "$out/share/applications/$(basename "$f")"
      done
      substituteInPlace $out/share/applications/*.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=ardia'

      install -m 444 -D ${appimageContents}/share/icons/hicolor/256x256/apps/ardia.png \
        $out/share/icons/hicolor/256x256/apps/ardia.png
    '';

    meta = meta;
  };

  # appimage-run build: permissive sandbox, GNOME extension support.
  ardia-appimage = stdenv.mkDerivation {
    inherit pname version src meta;

    nativeBuildInputs = [ makeWrapper ];
    dontUnpack = true;
    dontBuild = true;

    installPhase = ''
      runHook preInstall

      install -Dm755 ${src} $out/share/${pname}/${pname}.AppImage

      for f in ${appimageContents}/share/applications/*.desktop; do
        install -m 444 -D "$f" "$out/share/applications/$(basename "$f")"
      done
      substituteInPlace $out/share/applications/*.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=ardia'

      install -m 444 -D ${appimageContents}/share/icons/hicolor/256x256/apps/ardia.png \
        $out/share/icons/hicolor/256x256/apps/ardia.png

      makeWrapper ${appimage-run}/bin/appimage-run $out/bin/${pname} \
        --add-flags "$out/share/${pname}/${pname}.AppImage"

      runHook postInstall
    '';
  };
}
