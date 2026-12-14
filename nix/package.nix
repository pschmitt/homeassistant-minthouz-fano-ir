{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/minthouz_fano/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "minthouz_fano";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Minthouz Fano P12L Fan (IR)";
    homepage = "https://github.com/pschmitt/homeassistant-minthouz-fano-ir";
    changelog = "https://github.com/pschmitt/homeassistant-minthouz-fano-ir/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
