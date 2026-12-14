{ lib, ... }:
let
  apps = {
    audioPlayer = "mpv.desktop";
    # browser = "brave-origin.desktop";
    # browser = "chromium-browser.desktop";
    browser = "firefox.desktop";
    discord = "vesktop.desktop";
    # editor = "dev.zed.Zed.desktop";
    # editor = "code.desktop";
    editor = "codium.desktop";
    fileManager = "yazi.desktop";
    imageViewer = "imv-dir.desktop";
    officeSuite = "libreoffice.desktop";
    pdfViewer = "org.pwmt.zathura-pdf-mupdf.desktop";
    # terminal = "kitty.desktop";
    terminal = "com.mitchellh.ghostty.desktop";
    videoPlayer = "mpv.desktop";
  };

  mimeTypes = {
    audio = [
      "audio/aac"
      "audio/mpeg"
      "audio/ogg"
      "audio/opus"
      "audio/wav"
      "audio/webm"
      "audio/x-matroska"
    ];

    browser = [
      "text/html"
      "x-scheme-handler/about"
      "x-scheme-handler/http"
      "x-scheme-handler/https"
      "x-scheme-handler/unknown"
    ];

    directory = [ "inode/directory" ];
    discord = [ "x-scheme-handler/discord" ];

    image = [
      "image/bmp"
      "image/gif"
      "image/jpeg"
      "image/jpg"
      "image/png"
      "image/svg+xml"
      "image/tiff"
      "image/vnd.microsoft.icon"
      "image/webp"
    ];

    office = [
      "application/vnd.oasis.opendocument.text"
      "application/vnd.oasis.opendocument.spreadsheet"
      "application/vnd.oasis.opendocument.presentation"
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
      "application/vnd.openxmlformats-officedocument.presentationml.presentation"
      "application/msword"
      "application/vnd.ms-excel"
      "application/vnd.ms-powerpoint"
      "application/rtf"
    ];

    pdf = [ "application/pdf" ];
    terminal = [ "terminal" ];
    text = [ "text/plain" ];

    video = [
      "video/mp2t"
      "video/mp4"
      "video/mpeg"
      "video/ogg"
      "video/webm"
      "video/x-flv"
      "video/x-matroska"
      "video/x-msvideo"
    ];
  };

  categoryToApp = {
    audio = apps.audioPlayer;
    browser = apps.browser;
    directory = apps.fileManager;
    discord = apps.discord;
    image = apps.imageViewer;
    office = apps.officeSuite;
    pdf = apps.pdfViewer;
    terminal = apps.terminal;
    text = apps.editor;
    video = apps.videoPlayer;
  };

  buildAssociations = lib.listToAttrs (
    lib.flatten (
      lib.mapAttrsToList (
        category: mimes: map (mime: lib.nameValuePair mime [ categoryToApp.${category} ]) mimes
      ) mimeTypes
    )
  );
in
{
  xdg = {
    enable = true;
    configFile."mimeapps.list".force = true;
    mimeApps = {
      enable = true;
      associations.added = buildAssociations;
      defaultApplications = buildAssociations;
    };

    userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = true;
    };
  };
}
