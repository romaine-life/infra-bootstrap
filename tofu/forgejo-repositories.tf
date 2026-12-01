# The Forgejo repositories' own properties: each one's topics, whether it is archived, and the
# protection of its default branch. Nothing reads this list but tofu. Forgejo runs a repository's
# CI from its ci-<suite> topics (nelsong6/forgejo's topic suites, pipeline-templates suites/),
# and the suites, strip-owner, homesvc and the dependency updates read a repository's topics and
# archived flag from Forgejo, so a change here reaches them by changing the repository (PIPT-78).
#
# An entry's topics are the repository's exact topics, ci-<suite> ones included: one set by hand
# on Forgejo is taken off by the next apply. Its default branch, once it has a commit, requires
# its pull requests to pass every suite it runs: the default suite and each
# ci-<suite> topic's, as one glob per suite over its pull-request statuses, so renaming a suite's
# job needs no change here. An entry's checks are more status contexts its default branch requires
# beside its suites': its own workflows' (pipeline-templates' "CI / ..."). An empty repository is protected once its first commit is pushed,
# since a protected one could never take it. archived = true archives the repository; taking it
# out unarchives it.
#
# Signed in by this job's own token (forgejo-variables.tf).

locals {
  forgejo_repositories = {
    "nelsong6/artifact-keeper"                    = { topics = ["ci-cluster-service"] }
    "nelsong6/at-tmux"                            = { topics = ["app", "ci-cmake", "ci-release", "cmake-test-windows", "release-cmake", "version-from-manifest"] }
    "nelsong6/avatar-pack"                        = { topics = ["applier-avatars.home", "ci-go", "ci-release", "release-module"] }
    "nelsong6/avatars"                            = { topics = ["ci-cluster-service", "ci-go", "cluster-image"] }
    "nelsong6/emulation-screensaver"              = { topics = ["ci-docs"] }
    "nelsong6/fisch"                              = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "nelsong6/forgejo"                            = { topics = ["ci-cluster-service", "cluster-image", "version-from-manifest"] }
    "nelsong6/forgejo-runner"                     = { topics = ["app", "ci-cluster-service", "ci-release", "cluster-image", "release-external", "version-from-manifest"] }
    "nelsong6/hardware"                           = { topics = ["ci-docs"] }
    "nelsong6/home-cluster"                       = { topics = ["ci-cluster-service", "ci-powershell"] }
    "nelsong6/home-hub"                           = { topics = ["ci-cluster-service", "ci-go", "cluster-image"] }
    "nelsong6/jellyfin"                           = { topics = ["ci-cluster-service", "nas"] }
    "nelsong6/journal-biking"                     = { topics = ["ci-docs"] }
    "nelsong6/journal-career"                     = { topics = ["ci-docs", "release-source"] }
    "nelsong6/journal-dreams"                     = { topics = ["ci-docs"] }
    "nelsong6/journal-llm-philosophy"             = { topics = ["ci-docs", "release-source"] }
    "nelsong6/journal-music"                      = { topics = ["ci-docs"] }
    "nelsong6/journal-politics"                   = { topics = ["ci-docs", "release-source"] }
    "nelsong6/journal-psychology-philosophy"      = { topics = ["ci-docs", "release-source"] }
    "nelsong6/journal-technology-philosophy"      = { topics = ["ci-docs"] }
    "nelsong6/lights-phone"                       = { topics = ["ci-android", "ci-release", "release-android"] }
    "nelsong6/looper"                             = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "nelsong6/music-core"                         = { topics = ["ci-release", "ci-rust", "release-external", "rust-test-windows"] }
    "nelsong6/nas-backup"                         = { topics = ["ci-python", "nas"] }
    "nelsong6/ntfy"                               = { topics = ["ci-cluster-service", "ci-powershell"] }
    "nelsong6/openbao"                            = { topics = ["ci-cluster-service", "ci-tofu"] }
    "nelsong6/openproject"                        = { topics = ["ci-cluster-service", "ci-tofu", "cluster-image", "service-postgres"] }
    "nelsong6/pcloud-sync"                        = { topics = ["ci-python", "nas"] }
    "nelsong6/phone-helper"                       = { topics = ["ci-android", "ci-release", "release-android"] }
    "nelsong6/session-index"                      = { topics = ["ci-cluster-service", "ci-go", "cluster-image", "service-manticore"] }
    "nelsong6/sf6-nelson-lab"                     = { topics = ["ci-python"] }
    "nelsong6/shows"                              = { topics = ["ci-powershell", "ci-release", "ci-rust", "release-archive", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "nelsong6/shows-phone"                        = { topics = ["ci-android", "ci-release", "release-android"] }
    "nelsong6/shows-remote"                       = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"] }
    "nelsong6/spotify-player"                     = { topics = ["app", "ci-cluster-service", "ci-release", "ci-rust", "cluster-image", "release-rust", "release-source-list", "rust-build-linux-amd64", "rust-build-windows-amd64", "rust-machete", "rust-test-windows", "rust-typos", "version-from-manifest"] }
    "nelsong6/torrent"                            = { topics = ["ci-cluster-service", "cluster-image"] }
    "nelsong6/tuner"                              = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "nelsong6/ux-journal"                         = { topics = ["ci-docs", "release-source"] }
    "romaine-life/agalmata"                       = { topics = ["ci-docs"] }
    "romaine-life/agent-guidance"                 = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/alertstate"                     = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/ambience"                       = { topics = ["ci-go", "ci-tofu", "ci-web-app", "web-image"] }
    "romaine-life/at"                             = { topics = ["app", "ci-powershell", "ci-release", "release-powershell", "windows-powershell"] }
    "romaine-life/at-claude"                      = { topics = ["app", "ci-go", "ci-release", "release-go"] }
    "romaine-life/at-home-tools"                  = { topics = ["ci-docs"], archived = true }
    "romaine-life/at-protocol"                    = { topics = ["ci-cmake", "cmake-test-linux", "cmake-test-windows"] }
    "romaine-life/at-terminal"                    = { topics = ["app", "ci-release", "ci-rust", "release-archive", "release-rust", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"] }
    "romaine-life/at-update"                      = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/attend"                         = { topics = ["ci-go", "ci-release", "go-test-linux", "release-module"] }
    "romaine-life/auth"                           = { topics = ["app", "ci-go", "ci-release", "ci-tofu", "ci-web-app", "go-test-linux", "go-test-windows", "release-go", "web-image"] }
    "romaine-life/authenticode"                   = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/browser-test"                   = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/buildinfo"                      = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/chess-tactics"                  = { topics = ["chess", "ci-cluster-service", "ci-tofu", "ci-web-app", "game", "roguelike", "service-postgres", "web-history", "web-image"] }
    "romaine-life/chrome-tab"                     = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/claude-pane"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/claude-transcripts"             = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/claudeplugin"                   = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/cluster"                        = { topics = ["ci-go", "ci-release", "go-test-linux", "release-module"] }
    "romaine-life/codexguidance"                  = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/composer"                       = { topics = ["ci-go", "ci-release", "go-test-linux", "go-test-windows", "release-module"] }
    "romaine-life/crenellation"                   = { topics = ["arcade", "game", "rampart"], archived = true }
    "romaine-life/cursor-record"                  = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/dungeon-crawler"                = { topics = ["ci-cluster-service", "ci-go", "ci-web-app", "web-image"] }
    "romaine-life/eight-queens"                   = { topics = ["ci-tofu", "ci-web-app", "web-static"] }
    "romaine-life/event-logs"                     = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/eventlogs"                      = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/feed"                           = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/feed-client"                    = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/forgejo-api"                    = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/forgejo-management"             = { topics = ["app", "ci-go", "ci-release", "go-race", "go-test-linux", "go-test-windows", "release-go"] }
    "romaine-life/forgejo-sync"                   = { topics = ["ci-cluster-service", "ci-go", "cluster-image"] }
    "romaine-life/fzt"                            = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/fzt-automate"                   = { topics = ["app", "ci-go", "ci-release", "go-test-linux", "go-test-windows", "release-go"] }
    "romaine-life/fzt-browser"                    = { topics = ["ci-go", "ci-release", "release-go"] }
    "romaine-life/fzt-desktop"                    = { topics = ["ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/fzt-emoji"                      = { topics = ["ci-go", "go-test-windows"] }
    "romaine-life/fzt-frontend"                   = { topics = ["ci-cluster-service", "ci-go", "ci-release", "ci-web-app", "cluster-image", "go-test-windows", "release-module"] }
    "romaine-life/fzt-picker"                     = { topics = ["app", "ci-go", "ci-release", "ci-rust", "go-test-windows", "release-go", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/fzt-terminal"                   = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/guitar-tabs"                    = { topics = ["app", "ci-go", "ci-release", "go-test-linux", "go-test-windows", "release-go"] }
    "romaine-life/gvoice-tui"                     = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/home-sync"                      = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/homesvc"                        = { topics = ["app", "ci-go", "ci-release", "go-race", "go-test-linux", "go-test-windows", "release-go"] }
    "romaine-life/ics-to-gcal"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/infra-bootstrap"                = { topics = ["ci-tofu"] }
    "romaine-life/kill-me"                        = { topics = ["ci-cluster-service", "ci-tofu", "ci-web-app", "web-image"] }
    "romaine-life/landing-page"                   = { topics = ["ci-cluster-service", "ci-web-app", "web-image"] }
    "romaine-life/lights"                         = { topics = ["ci-tofu", "ci-web-app", "web-static"] }
    "romaine-life/log-ship"                       = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/logline"                        = { topics = ["ci-cmake", "ci-dotnet", "ci-go", "ci-release", "ci-rust", "ci-web-app", "cmake-test-linux", "cmake-test-windows", "dotnet-test-windows", "go-test-windows", "release-module", "rust-test-windows"] }
    "romaine-life/logline-cli"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/logship"                        = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/macrocraft"                     = { topics = ["ci-docs", "game", "godot", "rts"] }
    "romaine-life/magnet-open"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/menu-save"                      = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/merge-queue"                    = { topics = ["ci-cluster-service", "ci-go", "cluster-image", "go-race"] }
    "romaine-life/mgba"                           = { topics = ["app", "ci-release", "version-from-manifest"] }
    "romaine-life/my-homepage"                    = { topics = ["ci-cluster-service", "ci-tofu", "ci-web-app", "fzt-downstream", "web-image"] }
    "romaine-life/nas"                            = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/nas-admin"                      = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/nascred"                        = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/netclient"                      = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/netfs"                          = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/one-copy"                       = { topics = ["ci-go", "ci-release", "ci-rust", "go-test-linux", "go-test-windows", "release-module", "rust-test-linux", "rust-test-windows"] }
    "romaine-life/owner-guard"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/ownsettings"                    = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/ozzy-mari-extravaganza"         = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/pcloud-backup"                  = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/phone"                          = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/pipeline-templates"             = { topics = ["ci-release", "release-module"], checks = ["CI / * (pull_request)"] }
    "romaine-life/pokemon-generator"              = { topics = ["ci-cluster-service", "ci-go", "ci-web-app", "web-image"] }
    "romaine-life/pokosmari"                      = { topics = ["ci-cluster-service", "ci-go", "ci-web-app", "web-image"] }
    "romaine-life/power-lines-gba"                = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-gba"] }
    "romaine-life/pr"                             = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/preview"                        = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/prompt-links"                   = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/pull-request"                   = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/recorder"                       = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/repo-read"                      = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/router"                         = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/routerfw"                       = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/search"                         = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/sessionnote"                    = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/shell-config"                   = { topics = ["ci-powershell"] }
    "romaine-life/shell-config-profile-1"         = { topics = ["ci-powershell", "windows-powershell"] }
    "romaine-life/shell-config-profile-5"         = { topics = ["ci-powershell", "windows-powershell"] }
    "romaine-life/shell-config-profile-home"      = { topics = ["ci-powershell", "windows-powershell"] }
    "romaine-life/sign-build"                     = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/site-login"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/spawn"                          = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/spire-pad"                      = { topics = ["ci-docs"] }
    "romaine-life/spirelens"                      = { topics = ["app", "ci-dotnet", "ci-go", "ci-release", "dotnet-test-windows", "go-test-linux", "go-test-windows", "release-dotnet", "release-go"] }
    "romaine-life/spirelens-mcp"                  = { topics = ["ci-docs", "ci-python"] }
    "romaine-life/string-box"                     = { topics = ["ci-docs", "ci-python", "release-source"] }
    "romaine-life/string-lab"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/strip"                          = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/strip-owner"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/strip-protocol"                 = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/strip-store"                    = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/term-share"                     = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/termconsole"                    = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"] }
    "romaine-life/terminal-share"                 = { topics = ["ci-cluster-service", "ci-go", "ci-tofu", "ci-web-app", "web-image"] }
    "romaine-life/terraform-provider-forgejo"     = { topics = ["ci-go", "ci-release", "release-go", "release-tofu-provider"] }
    "romaine-life/terraform-provider-openproject" = { topics = ["ci-go", "ci-release", "release-go", "release-tofu-provider"] }
    "romaine-life/tmux-preview"                   = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/tmux-strip"                     = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/tmux-throwaway"                 = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/transcript"                     = { topics = ["ci-go", "ci-release", "go-test-linux", "release-module"] }
    "romaine-life/travel"                         = { topics = ["ci-cluster-service", "ci-docs", "ci-web-app", "web-image"] }
    "romaine-life/tuimail"                        = { topics = ["app", "ci-cluster-service", "ci-release", "ci-rust", "cluster-image", "release-archive", "release-rust", "rust-audit", "rust-build-linux-amd64", "rust-build-linux-arm64", "rust-build-windows-amd64", "rust-build-windows-arm64", "rust-test-linux", "rust-test-windows", "service-greenmail", "version-from-manifest"] }
    "romaine-life/where-nelson"                   = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/window-shot"                    = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/work-item-management"           = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
    "romaine-life/worktree"                       = { topics = ["app", "ci-go", "ci-release", "go-test-windows", "release-go"] }
  }

  forgejo_suites = {
    for name, repo in local.forgejo_repositories : name => sort([
      for topic in repo.topics : trimprefix(topic, "ci-") if startswith(topic, "ci-")
    ])
  }
}

data "forgejo_repository" "listed" {
  for_each = local.forgejo_repositories
  owner    = split("/", each.key)[0]
  name     = split("/", each.key)[1]
}

resource "forgejo_repository_topics" "listed" {
  for_each = local.forgejo_repositories
  owner    = split("/", each.key)[0]
  name     = split("/", each.key)[1]
  topics   = each.value.topics
}

resource "forgejo_repository_archive" "listed" {
  for_each = { for name, repo in local.forgejo_repositories : name => repo if try(repo.archived, false) }
  owner    = split("/", each.key)[0]
  name     = split("/", each.key)[1]

  # Forgejo freezes an archived repository's branch protection (it refuses a change with 423),
  # so protection is set before the repository is archived. Topics can change either way.
  depends_on = [forgejo_branch_protection.listed]
}

locals {
  # A repository's default branch is protected once it runs a suite and has a commit.
  forgejo_protected = {
    for name, suites in local.forgejo_suites : name => suites
    if length(suites) > 0 && !data.forgejo_repository.listed[name].empty
  }
}

resource "forgejo_branch_protection" "listed" {
  for_each              = local.forgejo_protected
  repository_id         = data.forgejo_repository.listed[each.key].id
  branch_name           = data.forgejo_repository.listed[each.key].default_branch
  enable_push           = false
  enable_status_check   = true
  status_check_contexts = concat([for suite in concat(["default"], each.value) : "Suite ${suite} / * (pull_request)"], try(local.forgejo_repositories[each.key].checks, []))

  # The list decides which suites a pull request must pass. A new rule also refuses pushes, as
  # Fleet made them; after that, whether pushes are taken (romaine-life/at takes fzt-frontend's
  # menu edits straight to main) and the other rules (rejected reviews, an outdated branch, who
  # may push) stay as each repository has them.
  lifecycle {
    ignore_changes = [
      enable_push,
      block_on_rejected_reviews,
      block_on_outdated_branch,
      block_on_official_review_requests,
      dismiss_stale_approvals,
      required_approvals,
      require_signed_commits,
      enable_push_whitelist,
      push_whitelist_usernames,
      push_whitelist_teams,
      push_whitelist_deploy_keys,
      enable_merge_whitelist,
      merge_whitelist_usernames,
      merge_whitelist_teams,
      enable_approvals_whitelist,
      approvals_whitelist_usernames,
      approvals_whitelist_teams,
      protected_file_patterns,
      unprotected_file_patterns,
    ]
  }
}

# Every repository the list held when it moved here from pipeline-templates fleet.json (PIPT-78):
# their topics and protection already existed, so they are adopted rather than created. A
# repository added to the list later is created by tofu and needs no entry here.
locals {
  forgejo_adopted = toset([
    "nelsong6/artifact-keeper",
    "nelsong6/at-tmux",
    "nelsong6/avatar-pack",
    "nelsong6/avatars",
    "nelsong6/emulation-screensaver",
    "nelsong6/fisch",
    "nelsong6/forgejo",
    "nelsong6/forgejo-runner",
    "nelsong6/hardware",
    "nelsong6/home-cluster",
    "nelsong6/home-hub",
    "nelsong6/jellyfin",
    "nelsong6/journal-biking",
    "nelsong6/journal-career",
    "nelsong6/journal-dreams",
    "nelsong6/journal-llm-philosophy",
    "nelsong6/journal-music",
    "nelsong6/journal-politics",
    "nelsong6/journal-psychology-philosophy",
    "nelsong6/journal-technology-philosophy",
    "nelsong6/lights-phone",
    "nelsong6/looper",
    "nelsong6/music-core",
    "nelsong6/nas-backup",
    "nelsong6/ntfy",
    "nelsong6/openbao",
    "nelsong6/openproject",
    "nelsong6/pcloud-sync",
    "nelsong6/phone-helper",
    "nelsong6/session-index",
    "nelsong6/sf6-nelson-lab",
    "nelsong6/shows",
    "nelsong6/shows-phone",
    "nelsong6/shows-remote",
    "nelsong6/spotify-player",
    "nelsong6/torrent",
    "nelsong6/tuner",
    "nelsong6/ux-journal",
    "romaine-life/agalmata",
    "romaine-life/agent-guidance",
    "romaine-life/alertstate",
    "romaine-life/ambience",
    "romaine-life/at",
    "romaine-life/at-claude",
    "romaine-life/at-home-tools",
    "romaine-life/at-protocol",
    "romaine-life/at-terminal",
    "romaine-life/at-update",
    "romaine-life/attend",
    "romaine-life/auth",
    "romaine-life/authenticode",
    "romaine-life/browser-test",
    "romaine-life/buildinfo",
    "romaine-life/chess-tactics",
    "romaine-life/chrome-tab",
    "romaine-life/claude-pane",
    "romaine-life/claude-transcripts",
    "romaine-life/claudeplugin",
    "romaine-life/cluster",
    "romaine-life/codexguidance",
    "romaine-life/composer",
    "romaine-life/crenellation",
    "romaine-life/cursor-record",
    "romaine-life/dungeon-crawler",
    "romaine-life/eight-queens",
    "romaine-life/event-logs",
    "romaine-life/eventlogs",
    "romaine-life/feed",
    "romaine-life/feed-client",
    "romaine-life/forgejo-api",
    "romaine-life/forgejo-management",
    "romaine-life/forgejo-sync",
    "romaine-life/fzt",
    "romaine-life/fzt-automate",
    "romaine-life/fzt-browser",
    "romaine-life/fzt-desktop",
    "romaine-life/fzt-emoji",
    "romaine-life/fzt-frontend",
    "romaine-life/fzt-picker",
    "romaine-life/fzt-terminal",
    "romaine-life/guitar-tabs",
    "romaine-life/gvoice-tui",
    "romaine-life/home-sync",
    "romaine-life/homesvc",
    "romaine-life/ics-to-gcal",
    "romaine-life/infra-bootstrap",
    "romaine-life/kill-me",
    "romaine-life/landing-page",
    "romaine-life/lights",
    "romaine-life/log-ship",
    "romaine-life/logline",
    "romaine-life/logline-cli",
    "romaine-life/logship",
    "romaine-life/macrocraft",
    "romaine-life/magnet-open",
    "romaine-life/menu-save",
    "romaine-life/merge-queue",
    "romaine-life/mgba",
    "romaine-life/my-homepage",
    "romaine-life/nas",
    "romaine-life/nas-admin",
    "romaine-life/nascred",
    "romaine-life/netclient",
    "romaine-life/netfs",
    "romaine-life/one-copy",
    "romaine-life/owner-guard",
    "romaine-life/ownsettings",
    "romaine-life/ozzy-mari-extravaganza",
    "romaine-life/pcloud-backup",
    "romaine-life/phone",
    "romaine-life/pokemon-generator",
    "romaine-life/pokosmari",
    "romaine-life/power-lines-gba",
    "romaine-life/pr",
    "romaine-life/preview",
    "romaine-life/prompt-links",
    "romaine-life/pull-request",
    "romaine-life/recorder",
    "romaine-life/repo-read",
    "romaine-life/router",
    "romaine-life/routerfw",
    "romaine-life/search",
    "romaine-life/sessionnote",
    "romaine-life/shell-config",
    "romaine-life/shell-config-profile-1",
    "romaine-life/shell-config-profile-5",
    "romaine-life/shell-config-profile-home",
    "romaine-life/sign-build",
    "romaine-life/site-login",
    "romaine-life/spawn",
    "romaine-life/spire-pad",
    "romaine-life/spirelens",
    "romaine-life/spirelens-mcp",
    "romaine-life/string-box",
    "romaine-life/string-lab",
    "romaine-life/strip",
    "romaine-life/strip-owner",
    "romaine-life/strip-protocol",
    "romaine-life/strip-store",
    "romaine-life/term-share",
    "romaine-life/termconsole",
    "romaine-life/terminal-share",
    "romaine-life/terraform-provider-forgejo",
    "romaine-life/terraform-provider-openproject",
    "romaine-life/tmux-preview",
    "romaine-life/tmux-strip",
    "romaine-life/tmux-throwaway",
    "romaine-life/transcript",
    "romaine-life/travel",
    "romaine-life/tuimail",
    "romaine-life/where-nelson",
    "romaine-life/window-shot",
    "romaine-life/work-item-management",
    "romaine-life/worktree",
  ])
}

import {
  for_each = { for name in local.forgejo_adopted : name => name if contains(keys(local.forgejo_repositories), name) }
  to       = forgejo_repository_topics.listed[each.key]
  id       = each.key
}

# An import can't wait on a data source, so this names the branch: each adopted repository had a
# commit, ran a suite and had its default branch protected, main but for these three.
locals {
  forgejo_adopted_master = toset(["nelsong6/at-tmux", "nelsong6/pcloud-sync", "nelsong6/spotify-player"])
}

import {
  for_each = { for name in local.forgejo_adopted : name => name if length(local.forgejo_suites[name]) > 0 }
  to       = forgejo_branch_protection.listed[each.key]
  id       = "${each.key}/${contains(local.forgejo_adopted_master, each.key) ? "master" : "main"}"
}

# Only a repository already archived when it was adopted is imported: one archived later has no
# archive to import yet, so tofu archives it (CREN-2, crenellation).
locals {
  forgejo_adopted_archived = toset(["romaine-life/at-home-tools"])
}

import {
  for_each = local.forgejo_adopted_archived
  to       = forgejo_repository_archive.listed[each.key]
  id       = each.key
}

# pipeline-templates joined the list with a protection rule and topics of its own, which tofu
# adopts (MQ-9). Its own CI (.forgejo/workflows/ci.yml, "CI / ...") stays required beside its
# suites, through its entry's checks.
import {
  to = forgejo_branch_protection.listed["romaine-life/pipeline-templates"]
  id = "romaine-life/pipeline-templates/main"
}
import {
  to = forgejo_repository_topics.listed["romaine-life/pipeline-templates"]
  id = "romaine-life/pipeline-templates"
}
