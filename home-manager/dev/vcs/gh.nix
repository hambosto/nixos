{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.gh = {
    enable = false;
    settings = {
      editor = (lib.getExe' pkgs.helix "hx");
      git_protocol = "ssh";
    };
  };

  programs.gh-dash = {
    enable = config.programs.gh.enable;
    settings = {
      confirmQuit = false;
      defaults = {
        issuesLimit = 20;
        layout = {
          issues = {
            assignees = {
              hidden = true;
              width = 20;
            };
            createdAt = {
              width = 5;
            };
            creator = {
              width = 10;
            };
            creatorIcon = {
              hidden = false;
            };
            repo = {
              width = 15;
            };
            updatedAt = {
              width = 5;
            };
          };
          prs = {
            assignees = {
              hidden = true;
              width = 20;
            };
            author = {
              width = 15;
            };
            authorIcon = {
              hidden = false;
            };
            base = {
              hidden = true;
              width = 15;
            };
            createdAt = {
              width = 5;
            };
            lines = {
              width = 15;
            };
            repo = {
              width = 20;
            };
            updatedAt = {
              width = 5;
            };
          };
        };
        prApproveComment = "LGTM";
        preview = {
          open = true;
          width = 50;
        };
        prsLimit = 20;
        refetchIntervalMinutes = 30;
        view = "prs";
      };
      issuesSections = [
        {
          filters = "is:open author:@me";
          title = "My Issues";
        }
        {
          filters = "is:open assignee:@me";
          title = "Assigned";
        }
        {
          filters = "is:open involves:@me -author:@me";
          title = "Involved";
        }
      ];
      keybindings = {
        branches = [ ];
        issues = [ ];
        prs = [ ];
        universal = [ ];
      };
      pager = {
        diff = (lib.getExe pkgs.diffnav);
      };
      prSections = [
        {
          filters = "is:open author:@me";
          title = "My Pull Requests";
          type = null;
        }
        {
          filters = "is:open review-requested:@me";
          title = "Needs My Review";
          type = null;
        }
        {
          filters = "is:open involves:@me -author:@me";
          title = "Involved";
          type = null;
        }
      ];

      repo = {
        branchesRefetchIntervalSeconds = 30;
        prsRefetchIntervalSeconds = 60;
      };
      repoPaths = { };
      showAuthorIcons = true;
      smartFilteringAtLaunch = true;
    };
  };
}
