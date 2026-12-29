{
  stdenv,
  fetchFromGitHub,
  lib,
  pkg-config,
  qt6,
  cmake,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "ace-of-penguins-2";
  version = "2.0.1";

  src = fetchFromGitHub {
    owner = "ChuckBown";
    repo = "Ace_of_Penguins_Solitaire_v2.0";
    tag = "V${finalAttrs.version}";
    hash = "sha256-SS3ezS4HhJ8i5bz+dAktjoomtjHlwqau/L1t7feX+pw=";
  };

  nativeBuildInputs = [
    pkg-config
    qt6.wrapQtAppsHook
    cmake
  ];

  buildInputs = [
    qt6.qtbase
  ];

  meta = {
    description = "A collection of classic one-player card and puzzle games, updated to run on both Linux and Windows";
    longDescription = ''
      Updated version of the Ace of Penguins solitaire suite.
      Originally written for unix and X11, this new version has been ported to QT and now works on either linux or Windows.
      Also includes many updated features over the old v1.4.
    '';
    homepage = "https://github.com/ChuckBown/Ace_of_Penguins_Solitaire_v2.0";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ mightyiam ];
    platforms = lib.platforms.linux;
  };
})
