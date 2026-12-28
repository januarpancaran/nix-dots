{ lib, userSettings, ... }:
let
  browser = "${userSettings.defaultBrowser}.desktop";
  loupe = "org.gnome.Loupe.desktop";
  zed = "dev.zed.Zed.desktop";
  papers = "org.gnome.Papers.desktop";
  onlyoffice = "onlyoffice-desktopeditors.desktop";

  # mapTo app [ mime types ] -> { mime = [ app ]; ... }
  mapTo = app: types: lib.genAttrs types (_: [ app ]);

  webTypes = [
    "text/html"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "application/xhtml+xml"
  ];

  imageTypes = [
    "image/jpeg"
    "image/png"
    "image/gif"
    "image/webp"
    "image/svg+xml"
    "image/bmp"
    "image/tiff"
    "image/avif"
  ];

  textTypes = [
    "text/plain"
    "text/markdown"
    "text/x-python"
    "text/x-csrc"
    "text/x-shellscript"
    "application/json"
    "application/xml"
    "application/x-yaml"
  ];

  readerTypes = [
    "application/pdf"
    "application/epub+zip"
    "image/vnd.djvu"
  ];

  officeTypes = [
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
    "application/vnd.openxmlformats-officedocument.presentationml.presentation"
    "application/msword"
    "application/vnd.ms-excel"
    "application/vnd.ms-powerpoint"
    "application/vnd.oasis.opendocument.text"
    "application/vnd.oasis.opendocument.spreadsheet"
    "application/vnd.oasis.opendocument.presentation"
    "text/csv"
  ];
in
{
  xdg.mime = {
    enable = true;

    defaultApplications =
      mapTo browser (
        webTypes
        ++ [
          "x-scheme-handler/about"
          "x-scheme-handler/unknown"
        ]
      )
      // mapTo loupe imageTypes
      // mapTo zed textTypes
      // mapTo papers readerTypes
      // mapTo onlyoffice officeTypes;

    addedAssociations =
      mapTo browser webTypes
      // mapTo loupe imageTypes
      // mapTo zed textTypes
      // mapTo papers readerTypes
      // mapTo onlyoffice officeTypes
      // {
        # text/plain has two associations
        "text/plain" = [
          zed
          onlyoffice
        ];
      };
  };
}
