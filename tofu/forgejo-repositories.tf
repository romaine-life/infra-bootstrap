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
# job needs no change here. An entry's checks are more status contexts its default branch
# requires beside its suites': its own workflows' (pipeline-templates' "CI / ..."). A go suite
# repository's default branch takes pushes from merge-queue alone, which writes its dependency
# bumps there (MQ-8). A world repository (world = true: a world's root and every repository its
# Cargo.lock takes crates from, merge-queue's world queue, MQ-28) is written by merge-queue alone:
# its default branch's merges too, which its batches land. An empty repository is protected once its first commit is pushed, since a
# protected one could never take it. archived = true archives the repository; taking it out
# unarchives it.
#
# A fork of an upstream project, <owner>/<upstream>-source (upstream's history with our commits
# on ours/<tag>, FRUN-3), carries no topics: no suite fits upstream's tree, so its own
# .forgejo/workflows/ci.yml is its check, and forgejo-management protect makes its default
# branch require it.
#
# Signed in by this job's own token (forgejo-variables.tf).

locals {
  forgejo_repositories = {
    "nelsong6/artifact-keeper"                    = { topics = ["ci-cluster-service"] }
    "ix/sessions"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/platform"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/flight"                                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/roles"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/requests"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/move"                                     = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/entry"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/install"                                  = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/assemble"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/launcher"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-rust", "rust-test-windows"], world = true }
    "ix/shell"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "test-tool-bash", "test-tool-hexdump", "version-from-manifest"], world = true }
    "ix/starship"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "version-from-manifest"], world = true }
    "ix/zoxide"                                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "version-from-manifest"], world = true }
    "ix/atuin"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "version-from-manifest"], world = true }
    "ix/ripgrep"                                  = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "version-from-manifest"], world = true }
    "ix/lsd"                                      = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "version-from-manifest"], world = true }
    "ix/bat"                                      = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows", "version-from-manifest"], world = true }
    "ix/ix"                                       = { topics = ["anvil-cargo", "anvil-sets", "app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"], world = true }
    "nelsong6/avatar-pack"                        = { topics = ["applier-avatars.home", "ci-release", "ci-rust", "release-module"] }
    "nelsong6/avatars"                            = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-test-linux"] }
    "nelsong6/emulation-screensaver"              = { topics = ["ci-docs"] }
    "ix/fisch"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "nelsong6/forgejo"                            = { topics = ["ci-cluster-service", "cluster-image", "version-from-manifest"] }
    "nelsong6/forgejo-runner"                     = { topics = ["app", "ci-cluster-service", "ci-release", "cluster-image", "release-external", "version-from-manifest"] }
    "nelsong6/forgejo-runner-source"              = { topics = [] }
    "nelsong6/forgejo-source"                     = { topics = [] }
    "nelsong6/gluetun-source"                     = { topics = [] }
    "nelsong6/hardware"                           = { topics = ["ci-docs"] }
    "nelsong6/home-cluster"                       = { topics = ["ci-cluster-service", "ci-powershell"] }
    "nelsong6/home-hub"                           = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-test-linux"] }
    "nelsong6/jellyfin"                           = { topics = ["ci-cluster-service", "nas"] }
    "nelsong6/journal-biking"                     = { topics = ["ci-docs"], archived = true }
    "nelsong6/journal-career"                     = { topics = ["ci-docs", "release-source"], archived = true }
    "nelsong6/journal-dreams"                     = { topics = ["ci-docs"], archived = true }
    "nelsong6/journal-llm-philosophy"             = { topics = ["ci-docs", "release-source"], archived = true }
    "nelsong6/journal-music"                      = { topics = ["ci-docs"], archived = true }
    "nelsong6/journal-politics"                   = { topics = ["ci-docs", "release-source"], archived = true }
    "nelsong6/journal-psychology-philosophy"      = { topics = ["ci-docs", "release-source"], archived = true }
    "nelsong6/journal-technology-philosophy"      = { topics = ["ci-docs"], archived = true }
    "nelsong6/journals"                           = { topics = ["ci-docs"] }
    "nelsong6/lights-phone"                       = { topics = ["ci-release", "release-external"] }
    "ix/looper"                                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/music-core"                               = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-windows"], world = true }
    "nelsong6/nas-backup"                         = { topics = ["ci-python", "nas"] }
    "nelsong6/ntfy"                               = { topics = ["ci-cluster-service", "ci-powershell"] }
    "nelsong6/openbao"                            = { topics = ["ci-cluster-service", "ci-tofu"] }
    "nelsong6/openproject"                        = { topics = ["ci-cluster-service", "ci-tofu", "cluster-image", "service-postgres"] }
    "nelsong6/pcloud-sync"                        = { topics = ["ci-python", "nas"] }
    "nelsong6/phone-helper"                       = { topics = ["ci-release", "release-external"] }
    "nelsong6/session-index"                      = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-test-linux", "service-manticore"] }
    "nelsong6/sf6-nelson-lab"                     = { topics = ["ci-python"] }
    "nelsong6/shows"                              = { topics = ["app", "ci-powershell", "ci-release", "ci-rust", "release-archive", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/shows-control"                            = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "nelsong6/shows-phone"                        = { topics = ["ci-release", "release-external"] }
    "ix/shows-remote"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/spotify-player"                           = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-machete", "rust-test-windows", "rust-typos"], world = true }
    "nelsong6/torrent"                            = { topics = ["ci-cluster-service", "cluster-image"] }
    "ix/tuner"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "nelsong6/ux-journal"                         = { topics = ["ci-docs", "release-source"], archived = true }
    "romaine-life/agalmata"                       = { topics = ["ci-docs"] }
    "ix/agent-guidance"                           = { topics = ["anvil-sets", "ci-go", "ci-release", "go-test-windows", "release-module"], archived = true }
    "ix/alertstate"                               = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/ambience"                                 = { topics = ["ci-go", "ci-tofu", "ci-web-app", "library", "web-image"] }
    "romaine-life/anvil"                          = { topics = ["ci-c", "ci-cluster-service", "cluster-image"] }
    "romaine-life/anvil-proof-app"                = { topics = ["anvil-cargo", "ci-release", "ci-rust", "release-rust", "rust-build-linux-amd64", "rust-test-windows"], world = true }
    "romaine-life/ammon"                          = { topics = ["ci-c"] }
    "romaine-life/anvil-proof-lib"                = { topics = ["anvil-cargo", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "romaine-life/at"                             = { topics = ["app", "ci-powershell", "ci-release", "release-powershell", "windows-powershell"] }
    "ix/base"                                     = { topics = ["ci-c"], world = true }
    "ix/decl"                                     = { topics = ["ci-c"], world = true }
    "ix/at-app"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/at-claude"                                = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/at-home-tools"                  = { topics = ["ci-docs"], archived = true }
    "ix/language"                                 = { topics = ["anvil-sets", "ci-cmake", "ci-release", "ci-rust", "cmake-test-linux", "cmake-test-windows", "release-module", "rust-test-windows"], world = true }
    "ix/window"                                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/at-update"                      = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-linux-amd64", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/attend"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/auth"                                     = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/auth-client"                              = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-linux", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/auth-service"                   = { topics = ["ci-tofu", "ci-web-app", "web-image"] }
    "romaine-life/authenticode"                   = { topics = ["ci-release", "ci-rust", "release-module", "rust-test-windows"] }
    "ix/browser-test"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/browser-test-driver"            = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-test-linux"] }
    "ix/buildinfo"                                = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/chess-tactics"                  = { topics = ["chess", "ci-cluster-service", "ci-tofu", "ci-web-app", "game", "roguelike", "service-postgres", "web-history", "web-image"] }
    "romaine-life/chrome-tab"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/claude-pane"                              = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/c-checker"                      = { topics = ["ci-c"] }
    "romaine-life/claude-transcripts"             = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/claudeplugin"                             = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/cluster"                                  = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/cluster-read"                   = { topics = ["ci-go", "ci-release", "go-test-windows", "release-go"] }
    "ix/codexguidance"                            = { topics = ["ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-windows"], archived = true }
    "ix/composer"                                 = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/crenellation"                   = { topics = ["arcade", "game", "rampart"], archived = true }
    "romaine-life/cursor-record"                  = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/dungeon-crawler"                = { topics = ["ci-cluster-service", "ci-rust", "ci-web-app", "rust-test-linux", "web-image"] }
    "romaine-life/eight-queens"                   = { topics = ["ci-tofu", "ci-web-app", "web-static"] }
    "romaine-life/event-logs"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/eventlogs"                      = { topics = ["ci-release", "ci-rust", "release-module", "rust-test-windows"] }
    "ix/feed"                                     = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/feed-client"                              = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/forgejo-api"                              = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/forgejo-management"                       = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "romaine-life/forgejo-sync"                   = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-test-linux"] }
    "ix/fzt"                                      = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-windows"], world = true }
    "ix/fzt-automate"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/fzt-browser"                    = { topics = ["ci-release", "ci-rust", "release-rust", "rust-build-wasm"] }
    "romaine-life/fzt-desktop"                    = { topics = ["ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/fzt-emoji"                      = { topics = ["ci-rust", "rust-test-windows"] }
    "romaine-life/fzt-frontend"                   = { topics = ["ci-cluster-service", "ci-release", "ci-web-app", "cluster-image"] }
    "romaine-life/fzt-picker"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/fzt-terminal"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/goflag"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/gojson"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/goos"                                     = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/gopath"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/gostrings"                                = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/gotime"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/guitar-tabs"                              = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/gvoice-tui"                               = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/home-sync"                      = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/homesvc"                                  = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/ics-to-gcal"                    = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/infra-bootstrap"                = { topics = ["ci-tofu"] }
    "romaine-life/inventory"                      = { topics = ["app", "ci-cluster-service", "ci-release", "ci-rust", "cluster-image", "release-rust", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"] }
    "romaine-life/kb-service"                     = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-test-linux"] }
    "ix/kb"                                       = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/kill-me"                        = { topics = ["ci-cluster-service", "ci-tofu", "ci-web-app", "web-image"] }
    "romaine-life/landing-page"                   = { topics = ["ci-cluster-service", "ci-web-app", "web-image"] }
    "romaine-life/lights"                         = { topics = ["ci-tofu", "ci-web-app", "web-static"] }
    "romaine-life/log-ship"                       = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/logline"                                  = { topics = ["anvil-sets", "ci-cmake", "ci-dotnet", "ci-go", "ci-release", "ci-rust", "ci-web-app", "cmake-test-linux", "cmake-test-windows", "dotnet-test-windows", "go-test-windows", "library", "release-module", "rust-test-windows"], world = true }
    "romaine-life/logline-cli"                    = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-linux-amd64", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"] }
    "romaine-life/logship"                        = { topics = ["ci-release", "ci-rust", "release-module", "rust-test-windows"] }
    "romaine-life/macrocraft"                     = { topics = ["ci-docs", "game", "godot", "rts"] }
    "romaine-life/magnet-open"                    = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/menu-save"                                = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/mgba"                           = { topics = ["app", "ci-release", "version-from-manifest"] }
    "romaine-life/my-homepage"                    = { topics = ["ci-cluster-service", "ci-tofu", "ci-web-app", "fzt-downstream", "web-image"] }
    "ix/nas"                                      = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/nas-admin"                                = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/nascred"                        = { topics = ["ci-release", "ci-rust", "release-module", "rust-test-windows"] }
    "ix/netclient"                                = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/netfs"                                    = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-windows"], world = true }
    "ix/one-copy"                                 = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/owner-guard"                              = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"] }
    "romaine-life/ownsettings"                    = { topics = ["ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"] }
    "ix/ozzy-mari-extravaganza"                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "romaine-life/pcloud-backup"                  = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/phone"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "romaine-life/pipeline-templates"             = { topics = ["ci-release", "release-module"], checks = ["CI / * (pull_request)"] }
    "romaine-life/pokemon-generator"              = { topics = ["ci-cluster-service", "ci-rust", "ci-web-app", "rust-test-linux", "web-image"] }
    "romaine-life/pokosmari"                      = { topics = ["ci-cluster-service", "ci-rust", "ci-web-app", "rust-test-linux", "web-image"] }
    "romaine-life/power-lines-gba"                = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-gba"] }
    "ix/pr"                                       = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/preview"                        = { topics = ["ci-go", "ci-release", "go-test-windows", "release-module"], archived = true }
    "ix/prompt-links"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"] }
    "ix/pull-request"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/recorder"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/repo-read"                                = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/router"                                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/routerfw"                                 = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/search"                                   = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/sessionnote"                              = { topics = ["anvil-sets", "ci-go", "ci-release", "ci-rust", "go-test-windows", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/shell-config"                   = { topics = ["ci-powershell"] }
    "romaine-life/shell-config-profile-1"         = { topics = ["ci-powershell", "windows-powershell"] }
    "romaine-life/shell-config-profile-5"         = { topics = ["ci-powershell", "windows-powershell"] }
    "romaine-life/shell-config-profile-home"      = { topics = ["ci-powershell", "windows-powershell"] }
    "romaine-life/sign-build"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "ix/site-login"                               = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/spawn"                                    = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/spire-pad"                      = { topics = ["ci-docs"] }
    "romaine-life/spirelens"                      = { topics = ["app", "ci-dotnet", "ci-release", "ci-rust", "dotnet-test-windows", "release-dotnet", "release-rust", "rust-build-windows-amd64", "rust-test-linux", "rust-test-windows"] }
    "romaine-life/spirelens-mcp"                  = { topics = ["ci-docs", "ci-python"] }
    "romaine-life/spt-session"                    = { topics = ["ci-cluster-service", "ci-release", "ci-rust", "cluster-image", "release-rust", "rust-build-linux-amd64"] }
    "romaine-life/string-box"                     = { topics = ["ci-docs", "ci-python", "release-source"] }
    "romaine-life/string-lab"                     = { topics = ["app", "ci-release", "ci-rust", "release-rust", "rust-build-windows-amd64", "rust-test-windows"] }
    "romaine-life/strip"                          = { topics = ["ci-go", "ci-release", "ci-rust", "go-test-windows", "release-module", "rust-test-windows"], archived = true }
    "ix/strip-owner"                              = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/strip-protocol"                           = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-windows"], world = true }
    "ix/strip-store"                              = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-windows"], world = true }
    "ix/tcell-types"                              = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/term-share"                               = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/termconsole"                              = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/terminal-share"                 = { topics = ["ci-cluster-service", "ci-rust", "ci-tofu", "ci-web-app", "rust-test-linux", "web-image"] }
    "romaine-life/terraform-provider-forgejo"     = { topics = ["ci-go", "ci-release", "release-go", "release-tofu-provider", "service-forgejo"] }
    "romaine-life/terraform-provider-openproject" = { topics = ["ci-go", "ci-release", "release-go", "release-tofu-provider"] }
    "ix/preview"                                  = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/strip"                                    = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/replicant"                                = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/transcript"                               = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "romaine-life/travel"                         = { topics = ["ci-cluster-service", "ci-docs", "ci-web-app", "web-image"] }
    "ix/tuimail"                                  = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-audit", "rust-test-linux", "rust-test-windows", "service-greenmail"], world = true }
    "romaine-life/tuimail-session"                = { topics = ["ci-cluster-service", "ci-rust", "cluster-image", "rust-audit", "rust-test-linux", "service-greenmail"] }
    "ix/uniseg"                                   = { topics = ["anvil-sets", "ci-release", "ci-rust", "library", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/where-nelson"                             = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
    "ix/window-shot"                              = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/work-item-management"                     = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-linux", "rust-test-windows"], world = true }
    "ix/worktree"                                 = { topics = ["anvil-cargo", "anvil-sets", "ci-release", "ci-rust", "release-module", "rust-test-windows"], world = true }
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

# merge-queue lands a library with Cargo users, and each pull request of a set, as its own commit
# and then marks the pull request manually-merged (ATT-55; merge-queue queue.go and sets.go),
# which Forgejo refuses unless the repository allows it. A new repository doesn't: every
# repository carrying an anvil topic does, and one that loses its last anvil topic refuses it
# again. Forgejo never returns the setting, so a change made by hand on its settings page isn't
# seen (romaine-life/terraform-provider-forgejo forgejo_repository_manual_merge).
resource "forgejo_repository_manual_merge" "anvil" {
  for_each = { for name, repo in local.forgejo_repositories : name => repo if length(setintersection(repo.topics, local.forgejo_anvil_topics)) > 0 }
  owner    = split("/", each.key)[0]
  name     = split("/", each.key)[1]
}

resource "forgejo_repository_archive" "listed" {
  for_each = { for name, repo in local.forgejo_repositories : name => repo if try(repo.archived, false) }
  owner    = split("/", each.key)[0]
  name     = split("/", each.key)[1]

  # Forgejo freezes an archived repository's branch protection (it refuses a change with 423),
  # so protection is set before the repository is archived. Topics can change either way.
  depends_on = [forgejo_branch_protection.listed, forgejo_branch_protection.bumped]
}

locals {
  # A repository's default branch is protected once it runs a suite and has a commit.
  forgejo_protected = {
    for name, suites in local.forgejo_suites : name => suites
    if length(suites) > 0 && !data.forgejo_repository.listed[name].empty
  }

  # merge-queue writes each user's go.mod and go.sum bump straight onto its default branch once
  # a library it tested them with lands (MQ-8, RLMQ-6), so a go suite repository's branch takes
  # pushes from merge-queue's Forgejo user alone (forgejo_branch_protection.bumped). So does a
  # repository whose crates or pull requests anvil reads (the topics in forgejo_anvil_topics,
  # ATT-55): merge-queue pushes its Cargo bumps (a tag edit and cargo update -p) and its own
  # landing commit for a library with Cargo users or a set, which a Rust-only repository runs no
  # go suite to be given. A repository without them is bumped exactly as before.
  forgejo_bump_pusher  = "merge-queue"
  forgejo_anvil_topics = ["anvil-cargo", "anvil-sets"]
  forgejo_bumped = {
    for name, suites in local.forgejo_protected : name => suites
    if contains(suites, "go") || length(setintersection(local.forgejo_repositories[name].topics, local.forgejo_anvil_topics)) > 0 || try(local.forgejo_repositories[name].world, false)
  }
}

resource "forgejo_branch_protection" "listed" {
  for_each              = { for name, suites in local.forgejo_protected : name => suites if !contains(keys(local.forgejo_bumped), name) }
  repository_id         = data.forgejo_repository.listed[each.key].id
  branch_name           = data.forgejo_repository.listed[each.key].default_branch
  enable_push           = false
  enable_status_check   = true
  status_check_contexts = concat([for suite in concat(["default"], each.value) : "Suite ${suite} / * (pull_request)"], try(local.forgejo_repositories[each.key].checks, []))

  # The list decides which suites a pull request must pass. A new rule also refuses pushes, as
  # Fleet made them; after that, whether pushes are taken (romaine-life/at takes fzt-frontend's
  # menu edits straight to main) and the other rules (rejected reviews, an outdated branch, who
  # may push) stay as each repository has them. A go suite repository's rule is bumped's below,
  # as is one carrying an anvil topic: one that gains or loses the go suite or its last anvil
  # topic moves between the two with a moved block, or the apply deletes its rule and creates it
  # again.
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

# merge-queue's write access to each go suite repository. Forgejo keeps in a push whitelist only a
# user with access to the repository of their own (a site administrator's isn't), and drops any
# other without a word, so bumped's whitelist names merge-queue only once it is a collaborator: the
# first apply of bumped without it failed on every rule ("push_whitelist_usernames ... does not
# correlate", MQ-8).
resource "forgejo_collaborator" "bump_pusher" {
  for_each      = local.forgejo_bumped
  repository_id = data.forgejo_repository.listed[each.key].id
  user          = local.forgejo_bump_pusher
  permission    = "write"

  # Forgejo reads a site administrator's permission back as owner, whatever the grant says, so
  # the grant is what's kept: what matters is the access of its own the whitelist needs.
  #
  # A repository that leaves the go suite loses its grant while its rule moves to listed and is
  # updated. The rule's state still names bumped's dependency on the grant, and OpenTofu runs a
  # dependent's update after its dependency's destroy unless the dependency is
  # create_before_destroy. Destroyed first, the grant takes merge-queue off the whitelist Forgejo
  # returns, and the update, which still sends it (listed ignores the whitelist), fails as an
  # inconsistent result: all six rules in infra-bootstrap pull request 63's apply (ATT-52, IB-5).
  # create_before_destroy turns that edge round, so the rule is updated before its grant goes:
  # cursor-record, the first repository to leave after it, applied rule then grant cleanly
  # (infra-bootstrap pull request 67, main run 509, IB-7). A grant is only replaced for another
  # repository or user, so creating the new one first never removes it.
  lifecycle {
    create_before_destroy = true
    ignore_changes        = [permission]
  }
}

# A go suite repository's default branch: protected as listed's are, and pushed to by
# merge-queue alone, which writes the bumps there. Who may push is the list's here, so a push
# setting made by hand on Forgejo is undone by the next apply; the other rules stay as each
# repository has them. A world repository's is merged into by merge-queue alone too: a world's
# default branch is an automation branch, written only by its queue's batches, which land each
# pull request as their own commit and mark it merged (kb world-queue-batches-one-event, MQ-28).
# Who may merge is the list's here as well: none named for a repository outside a world, which
# leaves Forgejo's own rule (whoever may write).
# The team landers may push beside merge-queue everywhere, and merge where a merge list exists (a
# world repository's); elsewhere anyone who may write may merge (forgejo-landers.tf).
resource "forgejo_branch_protection" "bumped" {
  for_each                   = local.forgejo_bumped
  depends_on                 = [forgejo_collaborator.bump_pusher]
  repository_id              = data.forgejo_repository.listed[each.key].id
  branch_name                = data.forgejo_repository.listed[each.key].default_branch
  enable_push                = true
  enable_push_whitelist      = true
  push_whitelist_usernames   = [local.forgejo_bump_pusher]
  push_whitelist_teams       = contains(local.forgejo_landers_rules, each.key) ? [local.forgejo_landers_team] : []
  push_whitelist_deploy_keys = false
  enable_merge_whitelist     = try(local.forgejo_repositories[each.key].world, false)
  merge_whitelist_usernames  = try(local.forgejo_repositories[each.key].world, false) ? [local.forgejo_bump_pusher] : []
  merge_whitelist_teams      = try(local.forgejo_repositories[each.key].world, false) && contains(local.forgejo_landers_rules, each.key) ? [local.forgejo_landers_team] : []
  enable_status_check        = true
  status_check_contexts      = concat([for suite in concat(["default"], each.value) : "Suite ${suite} / * (pull_request)"], try(local.forgejo_repositories[each.key].checks, []))

  lifecycle {
    ignore_changes = [
      block_on_rejected_reviews,
      block_on_outdated_branch,
      block_on_official_review_requests,
      dismiss_stale_approvals,
      required_approvals,
      require_signed_commits,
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
    "romaine-life/auth-client",
    "romaine-life/authenticode",
    "romaine-life/browser-test",
    "romaine-life/buildinfo",
    "romaine-life/chess-tactics",
    "romaine-life/chrome-tab",
    "romaine-life/claude-pane",
    "romaine-life/claude-transcripts",
    "romaine-life/claudeplugin",
    "romaine-life/cluster",
    "romaine-life/cluster-read",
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
    "romaine-life/kb",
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

# A repository adopted under an address it has since left (moved into ordos, ORD-23) is in the
# state under its moved key, so the imports below skip it (lookup's empty default).
# An import can't wait on a data source, so this names the branch: each adopted repository had a
# commit, ran a suite and had its default branch protected, main but for these three.
locals {
  forgejo_adopted_master = toset(["nelsong6/at-tmux", "nelsong6/pcloud-sync", "nelsong6/spotify-player"])
}

import {
  for_each = { for name in local.forgejo_adopted : name => name if length(lookup(local.forgejo_suites, name, [])) > 0 && !contains(lookup(local.forgejo_suites, name, []), "go") }
  to       = forgejo_branch_protection.listed[each.key]
  id       = "${each.key}/${contains(local.forgejo_adopted_master, each.key) ? "master" : "main"}"
}

import {
  for_each = { for name in local.forgejo_adopted : name => name if contains(lookup(local.forgejo_suites, name, []), "go") }
  to       = forgejo_branch_protection.bumped[each.key]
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

# The go suite repositories' rules, listed's until merge-queue was let push to them (MQ-8).
# avatars left the Go suite for Rust (AVATARS-8), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["nelsong6/avatars"]
  to   = forgejo_branch_protection.listed["nelsong6/avatars"]
}

# home-hub left the Go suite for Rust (HUB-6), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["nelsong6/home-hub"]
  to   = forgejo_branch_protection.listed["nelsong6/home-hub"]
}

# session-index left the Go suite for Rust (SESSIDX-8), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["nelsong6/session-index"]
  to   = forgejo_branch_protection.listed["nelsong6/session-index"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/agent-guidance"]
  to   = forgejo_branch_protection.bumped["romaine-life/agent-guidance"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/alertstate"]
  to   = forgejo_branch_protection.bumped["romaine-life/alertstate"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/ambience"]
  to   = forgejo_branch_protection.bumped["romaine-life/ambience"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/at-claude"]
  to   = forgejo_branch_protection.bumped["romaine-life/at-claude"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/attend"]
  to   = forgejo_branch_protection.bumped["romaine-life/attend"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/auth"]
  to   = forgejo_branch_protection.bumped["romaine-life/auth"]
}

# authenticode left the Go suite for Rust (ORD-123), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/authenticode"]
  to   = forgejo_branch_protection.listed["romaine-life/authenticode"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/buildinfo"]
  to   = forgejo_branch_protection.bumped["romaine-life/buildinfo"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/claude-pane"]
  to   = forgejo_branch_protection.bumped["romaine-life/claude-pane"]
}

# claude-transcripts left the Go suite for Rust (ORD-116 wave 2), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/claude-transcripts"]
  to   = forgejo_branch_protection.listed["romaine-life/claude-transcripts"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/claudeplugin"]
  to   = forgejo_branch_protection.bumped["romaine-life/claudeplugin"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/cluster"]
  to   = forgejo_branch_protection.bumped["romaine-life/cluster"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/codexguidance"]
  to   = forgejo_branch_protection.bumped["romaine-life/codexguidance"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/composer"]
  to   = forgejo_branch_protection.bumped["romaine-life/composer"]
}

# dungeon-crawler left the Go suite for Rust (ORD-119), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/dungeon-crawler"]
  to   = forgejo_branch_protection.listed["romaine-life/dungeon-crawler"]
}

# event-logs left the Go suite for Rust (ORD-120), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/event-logs"]
  to   = forgejo_branch_protection.listed["romaine-life/event-logs"]
}

# eventlogs left the Go suite for Rust (ORD-120), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/eventlogs"]
  to   = forgejo_branch_protection.listed["romaine-life/eventlogs"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/feed"]
  to   = forgejo_branch_protection.bumped["romaine-life/feed"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/feed-client"]
  to   = forgejo_branch_protection.bumped["romaine-life/feed-client"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/forgejo-api"]
  to   = forgejo_branch_protection.bumped["romaine-life/forgejo-api"]
}

# forgejo-sync left the Go suite for Rust (ORD-121), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/forgejo-sync"]
  to   = forgejo_branch_protection.listed["romaine-life/forgejo-sync"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/fzt"]
  to   = forgejo_branch_protection.bumped["romaine-life/fzt"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/fzt-automate"]
  to   = forgejo_branch_protection.bumped["romaine-life/fzt-automate"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/fzt-terminal"]
  to   = forgejo_branch_protection.bumped["romaine-life/fzt-terminal"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/guitar-tabs"]
  to   = forgejo_branch_protection.bumped["romaine-life/guitar-tabs"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/gvoice-tui"]
  to   = forgejo_branch_protection.bumped["romaine-life/gvoice-tui"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/homesvc"]
  to   = forgejo_branch_protection.bumped["romaine-life/homesvc"]
}

# log-ship left the Go suite for Rust (ORD-116 wave 2), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/log-ship"]
  to   = forgejo_branch_protection.listed["romaine-life/log-ship"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/logline"]
  to   = forgejo_branch_protection.bumped["romaine-life/logline"]
}

# logship left the Go suite for Rust (ORD-116 wave 2), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/logship"]
  to   = forgejo_branch_protection.listed["romaine-life/logship"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/menu-save"]
  to   = forgejo_branch_protection.bumped["romaine-life/menu-save"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/merge-queue"]
  to   = forgejo_branch_protection.bumped["romaine-life/merge-queue"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/nas"]
  to   = forgejo_branch_protection.bumped["romaine-life/nas"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/nas-admin"]
  to   = forgejo_branch_protection.bumped["romaine-life/nas-admin"]
}

# nascred left the Go suite for Rust (ORD-116 wave 2), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/nascred"]
  to   = forgejo_branch_protection.listed["romaine-life/nascred"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/netclient"]
  to   = forgejo_branch_protection.bumped["romaine-life/netclient"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/netfs"]
  to   = forgejo_branch_protection.bumped["romaine-life/netfs"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/one-copy"]
  to   = forgejo_branch_protection.bumped["romaine-life/one-copy"]
}

# ownsettings left the Go suite for Rust (ORD-116 wave 2), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/ownsettings"]
  to   = forgejo_branch_protection.listed["romaine-life/ownsettings"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/ozzy-mari-extravaganza"]
  to   = forgejo_branch_protection.bumped["romaine-life/ozzy-mari-extravaganza"]
}

# pokemon-generator left the Go suite for Rust (PG-5), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/pokemon-generator"]
  to   = forgejo_branch_protection.listed["romaine-life/pokemon-generator"]
}

# pokosmari left the Go suite for Rust (POK-4), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/pokosmari"]
  to   = forgejo_branch_protection.listed["romaine-life/pokosmari"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/pr"]
  to   = forgejo_branch_protection.bumped["romaine-life/pr"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/preview"]
  to   = forgejo_branch_protection.bumped["romaine-life/preview"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/pull-request"]
  to   = forgejo_branch_protection.bumped["romaine-life/pull-request"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/recorder"]
  to   = forgejo_branch_protection.bumped["romaine-life/recorder"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/repo-read"]
  to   = forgejo_branch_protection.bumped["romaine-life/repo-read"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/router"]
  to   = forgejo_branch_protection.bumped["romaine-life/router"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/routerfw"]
  to   = forgejo_branch_protection.bumped["romaine-life/routerfw"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/sessionnote"]
  to   = forgejo_branch_protection.bumped["romaine-life/sessionnote"]
}

# sign-build left the Go suite for Rust (ORD-123), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/sign-build"]
  to   = forgejo_branch_protection.listed["romaine-life/sign-build"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/spawn"]
  to   = forgejo_branch_protection.bumped["romaine-life/spawn"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/strip"]
  to   = forgejo_branch_protection.bumped["romaine-life/strip"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/strip-owner"]
  to   = forgejo_branch_protection.bumped["romaine-life/strip-owner"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/strip-protocol"]
  to   = forgejo_branch_protection.bumped["romaine-life/strip-protocol"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/strip-store"]
  to   = forgejo_branch_protection.bumped["romaine-life/strip-store"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/term-share"]
  to   = forgejo_branch_protection.bumped["romaine-life/term-share"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/termconsole"]
  to   = forgejo_branch_protection.bumped["romaine-life/termconsole"]
}

# terminal-share left the Go suite for Rust (TSH-2), so its protection moves back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/terminal-share"]
  to   = forgejo_branch_protection.listed["romaine-life/terminal-share"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/terraform-provider-forgejo"]
  to   = forgejo_branch_protection.bumped["romaine-life/terraform-provider-forgejo"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/terraform-provider-openproject"]
  to   = forgejo_branch_protection.bumped["romaine-life/terraform-provider-openproject"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/tmux-preview"]
  to   = forgejo_branch_protection.bumped["romaine-life/tmux-preview"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/tmux-strip"]
  to   = forgejo_branch_protection.bumped["romaine-life/tmux-strip"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/tmux-throwaway"]
  to   = forgejo_branch_protection.bumped["romaine-life/tmux-throwaway"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/transcript"]
  to   = forgejo_branch_protection.bumped["romaine-life/transcript"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/window-shot"]
  to   = forgejo_branch_protection.bumped["romaine-life/window-shot"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/work-item-management"]
  to   = forgejo_branch_protection.bumped["romaine-life/work-item-management"]
}

# The rules of repositories that left the go suite for the rust one (ATT-52), bumped's again
# listed's. Each is moved back rather than its block above deleted: without a move, the apply
# would delete the bumped rule while the adopted repositories' import took the same rule into
# listed. merge-queue's grant on each goes with it, after the rule's update (bump_pusher's
# create_before_destroy). The apply that moved the first six destroyed their grants first, before
# that was in place, and failed each update as an inconsistent result although Forgejo took the
# new checks; listed ignores the whitelist, so the next apply read it as Forgejo had it and settled.
moved {
  from = forgejo_branch_protection.bumped["nelsong6/avatar-pack"]
  to   = forgejo_branch_protection.listed["nelsong6/avatar-pack"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/browser-test"]
  to   = forgejo_branch_protection.listed["romaine-life/browser-test"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/chrome-tab"]
  to   = forgejo_branch_protection.listed["romaine-life/chrome-tab"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/at-update"]
  to   = forgejo_branch_protection.listed["romaine-life/at-update"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/home-sync"]
  to   = forgejo_branch_protection.listed["romaine-life/home-sync"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/cursor-record"]
  to   = forgejo_branch_protection.listed["romaine-life/cursor-record"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/forgejo-management"]
  to   = forgejo_branch_protection.listed["romaine-life/forgejo-management"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt-browser"]
  to   = forgejo_branch_protection.listed["romaine-life/fzt-browser"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt-emoji"]
  to   = forgejo_branch_protection.listed["romaine-life/fzt-emoji"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt-picker"]
  to   = forgejo_branch_protection.listed["romaine-life/fzt-picker"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/ics-to-gcal"]
  to   = forgejo_branch_protection.listed["romaine-life/ics-to-gcal"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/kb"]
  to   = forgejo_branch_protection.listed["romaine-life/kb"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/logline-cli"]
  to   = forgejo_branch_protection.listed["romaine-life/logline-cli"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/magnet-open"]
  to   = forgejo_branch_protection.listed["romaine-life/magnet-open"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/owner-guard"]
  to   = forgejo_branch_protection.listed["romaine-life/owner-guard"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/pcloud-backup"]
  to   = forgejo_branch_protection.listed["romaine-life/pcloud-backup"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/phone"]
  to   = forgejo_branch_protection.listed["romaine-life/phone"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/prompt-links"]
  to   = forgejo_branch_protection.listed["romaine-life/prompt-links"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/search"]
  to   = forgejo_branch_protection.listed["romaine-life/search"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/spirelens"]
  to   = forgejo_branch_protection.listed["romaine-life/spirelens"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/where-nelson"]
  to   = forgejo_branch_protection.listed["romaine-life/where-nelson"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/worktree"]
  to   = forgejo_branch_protection.listed["romaine-life/worktree"]
}

# ordos's world (MQ-28, ORD-48): a world repository takes the bumped rule, so these, listed
# before, move back.
moved {
  from = forgejo_branch_protection.listed["ordos/at-app"]
  to   = forgejo_branch_protection.bumped["ordos/at-app"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/attend"]
  to   = forgejo_branch_protection.bumped["ordos/attend"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/claudeplugin"]
  to   = forgejo_branch_protection.bumped["ordos/claudeplugin"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/cluster"]
  to   = forgejo_branch_protection.bumped["ordos/cluster"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/composer"]
  to   = forgejo_branch_protection.bumped["ordos/composer"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/forgejo-api"]
  to   = forgejo_branch_protection.bumped["ordos/forgejo-api"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/fzt"]
  to   = forgejo_branch_protection.bumped["ordos/fzt"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/goflag"]
  to   = forgejo_branch_protection.bumped["ordos/goflag"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/gojson"]
  to   = forgejo_branch_protection.bumped["ordos/gojson"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/goos"]
  to   = forgejo_branch_protection.bumped["ordos/goos"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/gopath"]
  to   = forgejo_branch_protection.bumped["ordos/gopath"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/gostrings"]
  to   = forgejo_branch_protection.bumped["ordos/gostrings"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/gotime"]
  to   = forgejo_branch_protection.bumped["ordos/gotime"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/language"]
  to   = forgejo_branch_protection.bumped["ordos/language"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/music-core"]
  to   = forgejo_branch_protection.bumped["ordos/music-core"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/one-copy"]
  to   = forgejo_branch_protection.bumped["ordos/one-copy"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/pr"]
  to   = forgejo_branch_protection.bumped["ordos/pr"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/routerfw"]
  to   = forgejo_branch_protection.bumped["ordos/routerfw"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/shows-control"]
  to   = forgejo_branch_protection.bumped["ordos/shows-control"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/spawn"]
  to   = forgejo_branch_protection.bumped["ordos/spawn"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/strip-protocol"]
  to   = forgejo_branch_protection.bumped["ordos/strip-protocol"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/strip-store"]
  to   = forgejo_branch_protection.bumped["ordos/strip-store"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/tcell-types"]
  to   = forgejo_branch_protection.bumped["ordos/tcell-types"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/transcript"]
  to   = forgejo_branch_protection.bumped["ordos/transcript"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/uniseg"]
  to   = forgejo_branch_protection.bumped["ordos/uniseg"]
}

# ix/alloc was renamed ix/base (Nelson, 2026-12-08, kb c-world-base-library): its entries follow it, so no write goes
# to the old address (Forgejo refuses writes through a redirect).
moved {
  from = forgejo_repository_topics.listed["ix/alloc"]
  to   = forgejo_repository_topics.listed["ix/base"]
}

moved {
  from = forgejo_branch_protection.listed["ix/alloc"]
  to   = forgejo_branch_protection.listed["ix/base"]
}

moved {
  from = forgejo_branch_protection.bumped["ix/alloc"]
  to   = forgejo_branch_protection.bumped["ix/base"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ix/alloc"]
  to   = forgejo_collaborator.bump_pusher["ix/base"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ix/alloc"]
  to   = forgejo_repository_manual_merge.anvil["ix/base"]
}

moved {
  from = forgejo_repository_archive.listed["ix/alloc"]
  to   = forgejo_repository_archive.listed["ix/base"]
}

# anvil left the Go suite for C (ORD-135), so its protection moves from bumped back to listed.
moved {
  from = forgejo_branch_protection.bumped["romaine-life/anvil"]
  to   = forgejo_branch_protection.listed["romaine-life/anvil"]
}
