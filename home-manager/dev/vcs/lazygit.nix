{
  programs.lazygit = {
    enable = false;
    settings = {
      disableStartupPopups = true;
      git = {
        commit.signOff = true;
        overrideGpg = true;
        parseEmoji = true;
      };
      gui = {
        nerdFontsVersion = "3";
        showBottomLine = false;
        showCommandLog = false;
        showListFooter = false;
        showRandomTip = false;
      };
      notARepository = "skip";
      promptToReturnFromSubprocess = false;
      update.method = "never";
    };
  };
}
