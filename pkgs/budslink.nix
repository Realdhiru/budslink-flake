{ lib
, stdenv
, fetchFromGitHub
, meson
, ninja
, pkg-config
, gobject-introspection
, wrapGAppsHook4
, desktop-file-utils
, gjs
, gtk4
, libadwaita
, glib
, libpulseaudio
, bluez
}:

stdenv.mkDerivation rec {
  pname = "budslink";
  version = "0.2.2";

  src = fetchFromGitHub {
    owner = "maniacx";
    repo = "BudsLink";
    rev = "734640a730e3e7a29f1d11b18c5f5ee0f19432af";
    fetchSubmodules = true;
    hash = "sha256-TAqmVe5J3+1Bi5tXkrb0qi7qZV2rGUt9e1L2YeMAppI=";
  };

  patches = [
    ../patches/0001-support-oneplus-nord-buds-3-and-universal-fallback.patch
  ];

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    gobject-introspection
    wrapGAppsHook4
    desktop-file-utils
  ];

  buildInputs = [
    glib
    gjs
    gtk4
    libadwaita
    libpulseaudio
    bluez
  ];

  meta = with lib; {
    description = "Battery status and ANC control for various Bluetooth earbuds on Linux";
    homepage = "https://github.com/maniacx/BudsLink";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    mainProgram = "budslink";
  };
}
