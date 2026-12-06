# The repositories that move into the Forgejo organization ordos (ORD-23, ORD-35; ordos
# docs/org/plan.md on branch ord-23-org-plan, made by its scripts/infra_moves.py from
# moves.tsv): the pieces of ordos, the libraries ordos uses, and nelsong6/at-tmux becoming
# ordos/sessions, six renamed on the way. A transfer keeps the repository's ID, so the
# protection and merge-queue's push right, keyed by it, are the same objects under the new key.
# The topics, manual merge and archive resources name the repository by owner and name, and the
# provider plans their move as an update when the old address leads to the new one (the
# transfer's redirect), so nothing is undone at the old address. A block whose old instance
# isn't in state (a repository with no archive, say) moves nothing.

moved {
  from = forgejo_repository_topics.listed["romaine-life/attend"]
  to   = forgejo_repository_topics.listed["ordos/attend"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/attend"]
  to   = forgejo_repository_manual_merge.anvil["ordos/attend"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/attend"]
  to   = forgejo_repository_archive.listed["ordos/attend"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/attend"]
  to   = forgejo_branch_protection.bumped["ordos/attend"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/attend"]
  to   = forgejo_collaborator.bump_pusher["ordos/attend"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/claudeplugin"]
  to   = forgejo_repository_topics.listed["ordos/claudeplugin"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/claudeplugin"]
  to   = forgejo_repository_manual_merge.anvil["ordos/claudeplugin"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/claudeplugin"]
  to   = forgejo_repository_archive.listed["ordos/claudeplugin"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/claudeplugin"]
  to   = forgejo_branch_protection.bumped["ordos/claudeplugin"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/claudeplugin"]
  to   = forgejo_collaborator.bump_pusher["ordos/claudeplugin"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/gojson"]
  to   = forgejo_repository_topics.listed["ordos/gojson"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/gojson"]
  to   = forgejo_repository_manual_merge.anvil["ordos/gojson"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/gojson"]
  to   = forgejo_repository_archive.listed["ordos/gojson"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/gojson"]
  to   = forgejo_branch_protection.listed["ordos/gojson"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/gojson"]
  to   = forgejo_branch_protection.bumped["ordos/gojson"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/gojson"]
  to   = forgejo_collaborator.bump_pusher["ordos/gojson"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/gostrings"]
  to   = forgejo_repository_topics.listed["ordos/gostrings"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/gostrings"]
  to   = forgejo_repository_manual_merge.anvil["ordos/gostrings"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/gostrings"]
  to   = forgejo_repository_archive.listed["ordos/gostrings"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/gostrings"]
  to   = forgejo_branch_protection.listed["ordos/gostrings"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/gostrings"]
  to   = forgejo_branch_protection.bumped["ordos/gostrings"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/gostrings"]
  to   = forgejo_collaborator.bump_pusher["ordos/gostrings"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/one-copy"]
  to   = forgejo_repository_topics.listed["ordos/one-copy"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/one-copy"]
  to   = forgejo_repository_manual_merge.anvil["ordos/one-copy"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/one-copy"]
  to   = forgejo_repository_archive.listed["ordos/one-copy"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/one-copy"]
  to   = forgejo_branch_protection.bumped["ordos/one-copy"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/one-copy"]
  to   = forgejo_collaborator.bump_pusher["ordos/one-copy"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/tcell-types"]
  to   = forgejo_repository_topics.listed["ordos/tcell-types"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/tcell-types"]
  to   = forgejo_repository_manual_merge.anvil["ordos/tcell-types"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/tcell-types"]
  to   = forgejo_repository_archive.listed["ordos/tcell-types"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/tcell-types"]
  to   = forgejo_branch_protection.listed["ordos/tcell-types"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/tcell-types"]
  to   = forgejo_branch_protection.bumped["ordos/tcell-types"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/tcell-types"]
  to   = forgejo_collaborator.bump_pusher["ordos/tcell-types"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/termconsole"]
  to   = forgejo_repository_topics.listed["ordos/termconsole"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/termconsole"]
  to   = forgejo_repository_manual_merge.anvil["ordos/termconsole"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/termconsole"]
  to   = forgejo_repository_archive.listed["ordos/termconsole"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/termconsole"]
  to   = forgejo_branch_protection.bumped["ordos/termconsole"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/termconsole"]
  to   = forgejo_collaborator.bump_pusher["ordos/termconsole"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/uniseg"]
  to   = forgejo_repository_topics.listed["ordos/uniseg"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/uniseg"]
  to   = forgejo_repository_manual_merge.anvil["ordos/uniseg"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/uniseg"]
  to   = forgejo_repository_archive.listed["ordos/uniseg"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/uniseg"]
  to   = forgejo_branch_protection.listed["ordos/uniseg"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/uniseg"]
  to   = forgejo_branch_protection.bumped["ordos/uniseg"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/uniseg"]
  to   = forgejo_collaborator.bump_pusher["ordos/uniseg"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/composer"]
  to   = forgejo_repository_topics.listed["ordos/composer"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/composer"]
  to   = forgejo_repository_manual_merge.anvil["ordos/composer"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/composer"]
  to   = forgejo_repository_archive.listed["ordos/composer"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/composer"]
  to   = forgejo_branch_protection.bumped["ordos/composer"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/composer"]
  to   = forgejo_collaborator.bump_pusher["ordos/composer"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/gopath"]
  to   = forgejo_repository_topics.listed["ordos/gopath"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/gopath"]
  to   = forgejo_repository_manual_merge.anvil["ordos/gopath"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/gopath"]
  to   = forgejo_repository_archive.listed["ordos/gopath"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/gopath"]
  to   = forgejo_branch_protection.listed["ordos/gopath"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/gopath"]
  to   = forgejo_branch_protection.bumped["ordos/gopath"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/gopath"]
  to   = forgejo_collaborator.bump_pusher["ordos/gopath"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/gotime"]
  to   = forgejo_repository_topics.listed["ordos/gotime"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/gotime"]
  to   = forgejo_repository_manual_merge.anvil["ordos/gotime"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/gotime"]
  to   = forgejo_repository_archive.listed["ordos/gotime"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/gotime"]
  to   = forgejo_branch_protection.listed["ordos/gotime"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/gotime"]
  to   = forgejo_branch_protection.bumped["ordos/gotime"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/gotime"]
  to   = forgejo_collaborator.bump_pusher["ordos/gotime"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/logline"]
  to   = forgejo_repository_topics.listed["ordos/logline"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/logline"]
  to   = forgejo_repository_manual_merge.anvil["ordos/logline"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/logline"]
  to   = forgejo_repository_archive.listed["ordos/logline"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/logline"]
  to   = forgejo_branch_protection.bumped["ordos/logline"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/logline"]
  to   = forgejo_collaborator.bump_pusher["ordos/logline"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/netclient"]
  to   = forgejo_repository_topics.listed["ordos/netclient"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/netclient"]
  to   = forgejo_repository_manual_merge.anvil["ordos/netclient"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/netclient"]
  to   = forgejo_repository_archive.listed["ordos/netclient"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/netclient"]
  to   = forgejo_branch_protection.bumped["ordos/netclient"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/netclient"]
  to   = forgejo_collaborator.bump_pusher["ordos/netclient"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/transcript"]
  to   = forgejo_repository_topics.listed["ordos/transcript"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/transcript"]
  to   = forgejo_repository_manual_merge.anvil["ordos/transcript"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/transcript"]
  to   = forgejo_repository_archive.listed["ordos/transcript"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/transcript"]
  to   = forgejo_branch_protection.bumped["ordos/transcript"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/transcript"]
  to   = forgejo_collaborator.bump_pusher["ordos/transcript"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/ambience"]
  to   = forgejo_repository_topics.listed["ordos/ambience"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/ambience"]
  to   = forgejo_repository_manual_merge.anvil["ordos/ambience"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/ambience"]
  to   = forgejo_repository_archive.listed["ordos/ambience"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/ambience"]
  to   = forgejo_branch_protection.bumped["ordos/ambience"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/ambience"]
  to   = forgejo_collaborator.bump_pusher["ordos/ambience"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/auth-client"]
  to   = forgejo_repository_topics.listed["ordos/auth-client"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/auth-client"]
  to   = forgejo_repository_manual_merge.anvil["ordos/auth-client"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/auth-client"]
  to   = forgejo_repository_archive.listed["ordos/auth-client"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/auth-client"]
  to   = forgejo_branch_protection.listed["ordos/auth-client"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/auth-client"]
  to   = forgejo_branch_protection.bumped["ordos/auth-client"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/auth-client"]
  to   = forgejo_collaborator.bump_pusher["ordos/auth-client"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/cluster"]
  to   = forgejo_repository_topics.listed["ordos/cluster"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/cluster"]
  to   = forgejo_repository_manual_merge.anvil["ordos/cluster"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/cluster"]
  to   = forgejo_repository_archive.listed["ordos/cluster"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/cluster"]
  to   = forgejo_branch_protection.bumped["ordos/cluster"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/cluster"]
  to   = forgejo_collaborator.bump_pusher["ordos/cluster"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/forgejo-api"]
  to   = forgejo_repository_topics.listed["ordos/forgejo-api"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/forgejo-api"]
  to   = forgejo_repository_manual_merge.anvil["ordos/forgejo-api"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/forgejo-api"]
  to   = forgejo_repository_archive.listed["ordos/forgejo-api"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/forgejo-api"]
  to   = forgejo_branch_protection.bumped["ordos/forgejo-api"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/forgejo-api"]
  to   = forgejo_collaborator.bump_pusher["ordos/forgejo-api"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/fzt"]
  to   = forgejo_repository_topics.listed["ordos/fzt"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/fzt"]
  to   = forgejo_repository_manual_merge.anvil["ordos/fzt"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/fzt"]
  to   = forgejo_repository_archive.listed["ordos/fzt"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt"]
  to   = forgejo_branch_protection.bumped["ordos/fzt"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/fzt"]
  to   = forgejo_collaborator.bump_pusher["ordos/fzt"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/goflag"]
  to   = forgejo_repository_topics.listed["ordos/goflag"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/goflag"]
  to   = forgejo_repository_manual_merge.anvil["ordos/goflag"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/goflag"]
  to   = forgejo_repository_archive.listed["ordos/goflag"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/goflag"]
  to   = forgejo_branch_protection.listed["ordos/goflag"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/goflag"]
  to   = forgejo_branch_protection.bumped["ordos/goflag"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/goflag"]
  to   = forgejo_collaborator.bump_pusher["ordos/goflag"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/goos"]
  to   = forgejo_repository_topics.listed["ordos/goos"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/goos"]
  to   = forgejo_repository_manual_merge.anvil["ordos/goos"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/goos"]
  to   = forgejo_repository_archive.listed["ordos/goos"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/goos"]
  to   = forgejo_branch_protection.listed["ordos/goos"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/goos"]
  to   = forgejo_branch_protection.bumped["ordos/goos"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/goos"]
  to   = forgejo_collaborator.bump_pusher["ordos/goos"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/routerfw"]
  to   = forgejo_repository_topics.listed["ordos/routerfw"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/routerfw"]
  to   = forgejo_repository_manual_merge.anvil["ordos/routerfw"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/routerfw"]
  to   = forgejo_repository_archive.listed["ordos/routerfw"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/routerfw"]
  to   = forgejo_branch_protection.bumped["ordos/routerfw"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/routerfw"]
  to   = forgejo_collaborator.bump_pusher["ordos/routerfw"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/sessionnote"]
  to   = forgejo_repository_topics.listed["ordos/sessionnote"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/sessionnote"]
  to   = forgejo_repository_manual_merge.anvil["ordos/sessionnote"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/sessionnote"]
  to   = forgejo_repository_archive.listed["ordos/sessionnote"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/sessionnote"]
  to   = forgejo_branch_protection.bumped["ordos/sessionnote"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/sessionnote"]
  to   = forgejo_collaborator.bump_pusher["ordos/sessionnote"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/shows"]
  to   = forgejo_repository_topics.listed["ordos/shows"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/shows"]
  to   = forgejo_repository_manual_merge.anvil["ordos/shows"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/shows"]
  to   = forgejo_repository_archive.listed["ordos/shows"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/shows"]
  to   = forgejo_branch_protection.listed["ordos/shows"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/shows"]
  to   = forgejo_branch_protection.bumped["ordos/shows"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/shows"]
  to   = forgejo_collaborator.bump_pusher["ordos/shows"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/alertstate"]
  to   = forgejo_repository_topics.listed["ordos/alertstate"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/alertstate"]
  to   = forgejo_repository_manual_merge.anvil["ordos/alertstate"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/alertstate"]
  to   = forgejo_repository_archive.listed["ordos/alertstate"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/alertstate"]
  to   = forgejo_branch_protection.bumped["ordos/alertstate"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/alertstate"]
  to   = forgejo_collaborator.bump_pusher["ordos/alertstate"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/buildinfo"]
  to   = forgejo_repository_topics.listed["ordos/buildinfo"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/buildinfo"]
  to   = forgejo_repository_manual_merge.anvil["ordos/buildinfo"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/buildinfo"]
  to   = forgejo_repository_archive.listed["ordos/buildinfo"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/buildinfo"]
  to   = forgejo_branch_protection.bumped["ordos/buildinfo"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/buildinfo"]
  to   = forgejo_collaborator.bump_pusher["ordos/buildinfo"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/feed-client"]
  to   = forgejo_repository_topics.listed["ordos/feed-client"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/feed-client"]
  to   = forgejo_repository_manual_merge.anvil["ordos/feed-client"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/feed-client"]
  to   = forgejo_repository_archive.listed["ordos/feed-client"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/feed-client"]
  to   = forgejo_branch_protection.bumped["ordos/feed-client"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/feed-client"]
  to   = forgejo_collaborator.bump_pusher["ordos/feed-client"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/fzt-frontend"]
  to   = forgejo_repository_topics.listed["ordos/fzt-frontend"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/fzt-frontend"]
  to   = forgejo_repository_manual_merge.anvil["ordos/fzt-frontend"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/fzt-frontend"]
  to   = forgejo_repository_archive.listed["ordos/fzt-frontend"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt-frontend"]
  to   = forgejo_branch_protection.bumped["ordos/fzt-frontend"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/fzt-frontend"]
  to   = forgejo_collaborator.bump_pusher["ordos/fzt-frontend"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/music-core"]
  to   = forgejo_repository_topics.listed["ordos/music-core"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/music-core"]
  to   = forgejo_repository_manual_merge.anvil["ordos/music-core"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/music-core"]
  to   = forgejo_repository_archive.listed["ordos/music-core"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/music-core"]
  to   = forgejo_branch_protection.listed["ordos/music-core"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/music-core"]
  to   = forgejo_branch_protection.bumped["ordos/music-core"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/music-core"]
  to   = forgejo_collaborator.bump_pusher["ordos/music-core"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/netfs"]
  to   = forgejo_repository_topics.listed["ordos/netfs"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/netfs"]
  to   = forgejo_repository_manual_merge.anvil["ordos/netfs"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/netfs"]
  to   = forgejo_repository_archive.listed["ordos/netfs"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/netfs"]
  to   = forgejo_branch_protection.bumped["ordos/netfs"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/netfs"]
  to   = forgejo_collaborator.bump_pusher["ordos/netfs"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/strip-protocol"]
  to   = forgejo_repository_topics.listed["ordos/strip-protocol"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/strip-protocol"]
  to   = forgejo_repository_manual_merge.anvil["ordos/strip-protocol"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/strip-protocol"]
  to   = forgejo_repository_archive.listed["ordos/strip-protocol"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/strip-protocol"]
  to   = forgejo_branch_protection.bumped["ordos/strip-protocol"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/strip-protocol"]
  to   = forgejo_collaborator.bump_pusher["ordos/strip-protocol"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/codexguidance"]
  to   = forgejo_repository_topics.listed["ordos/codexguidance"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/codexguidance"]
  to   = forgejo_repository_manual_merge.anvil["ordos/codexguidance"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/codexguidance"]
  to   = forgejo_repository_archive.listed["ordos/codexguidance"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/codexguidance"]
  to   = forgejo_branch_protection.bumped["ordos/codexguidance"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/codexguidance"]
  to   = forgejo_collaborator.bump_pusher["ordos/codexguidance"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/nas-admin"]
  to   = forgejo_repository_topics.listed["ordos/nas-admin"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/nas-admin"]
  to   = forgejo_repository_manual_merge.anvil["ordos/nas-admin"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/nas-admin"]
  to   = forgejo_repository_archive.listed["ordos/nas-admin"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/nas-admin"]
  to   = forgejo_branch_protection.bumped["ordos/nas-admin"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/nas-admin"]
  to   = forgejo_collaborator.bump_pusher["ordos/nas-admin"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/spawn"]
  to   = forgejo_repository_topics.listed["ordos/spawn"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/spawn"]
  to   = forgejo_repository_manual_merge.anvil["ordos/spawn"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/spawn"]
  to   = forgejo_repository_archive.listed["ordos/spawn"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/spawn"]
  to   = forgejo_branch_protection.bumped["ordos/spawn"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/spawn"]
  to   = forgejo_collaborator.bump_pusher["ordos/spawn"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/strip-store"]
  to   = forgejo_repository_topics.listed["ordos/strip-store"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/strip-store"]
  to   = forgejo_repository_manual_merge.anvil["ordos/strip-store"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/strip-store"]
  to   = forgejo_repository_archive.listed["ordos/strip-store"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/strip-store"]
  to   = forgejo_branch_protection.bumped["ordos/strip-store"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/strip-store"]
  to   = forgejo_collaborator.bump_pusher["ordos/strip-store"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/pr"]
  to   = forgejo_repository_topics.listed["ordos/pr"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/pr"]
  to   = forgejo_repository_manual_merge.anvil["ordos/pr"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/pr"]
  to   = forgejo_repository_archive.listed["ordos/pr"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/pr"]
  to   = forgejo_branch_protection.bumped["ordos/pr"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/pr"]
  to   = forgejo_collaborator.bump_pusher["ordos/pr"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/agent-guidance"]
  to   = forgejo_repository_topics.listed["ordos/agent-guidance"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/agent-guidance"]
  to   = forgejo_repository_manual_merge.anvil["ordos/agent-guidance"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/agent-guidance"]
  to   = forgejo_repository_archive.listed["ordos/agent-guidance"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/agent-guidance"]
  to   = forgejo_branch_protection.bumped["ordos/agent-guidance"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/agent-guidance"]
  to   = forgejo_collaborator.bump_pusher["ordos/agent-guidance"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/at-claude"]
  to   = forgejo_repository_topics.listed["ordos/at-claude"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/at-claude"]
  to   = forgejo_repository_manual_merge.anvil["ordos/at-claude"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/at-claude"]
  to   = forgejo_repository_archive.listed["ordos/at-claude"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/at-claude"]
  to   = forgejo_branch_protection.bumped["ordos/at-claude"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/at-claude"]
  to   = forgejo_collaborator.bump_pusher["ordos/at-claude"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/auth"]
  to   = forgejo_repository_topics.listed["ordos/auth"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/auth"]
  to   = forgejo_repository_manual_merge.anvil["ordos/auth"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/auth"]
  to   = forgejo_repository_archive.listed["ordos/auth"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/auth"]
  to   = forgejo_branch_protection.bumped["ordos/auth"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/auth"]
  to   = forgejo_collaborator.bump_pusher["ordos/auth"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/browser-test"]
  to   = forgejo_repository_topics.listed["ordos/browser-test"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/browser-test"]
  to   = forgejo_repository_manual_merge.anvil["ordos/browser-test"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/browser-test"]
  to   = forgejo_repository_archive.listed["ordos/browser-test"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/browser-test"]
  to   = forgejo_branch_protection.listed["ordos/browser-test"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/browser-test"]
  to   = forgejo_collaborator.bump_pusher["ordos/browser-test"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/claude-pane"]
  to   = forgejo_repository_topics.listed["ordos/claude-pane"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/claude-pane"]
  to   = forgejo_repository_manual_merge.anvil["ordos/claude-pane"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/claude-pane"]
  to   = forgejo_repository_archive.listed["ordos/claude-pane"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/claude-pane"]
  to   = forgejo_branch_protection.bumped["ordos/claude-pane"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/claude-pane"]
  to   = forgejo_collaborator.bump_pusher["ordos/claude-pane"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/feed"]
  to   = forgejo_repository_topics.listed["ordos/feed"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/feed"]
  to   = forgejo_repository_manual_merge.anvil["ordos/feed"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/feed"]
  to   = forgejo_repository_archive.listed["ordos/feed"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/feed"]
  to   = forgejo_branch_protection.bumped["ordos/feed"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/feed"]
  to   = forgejo_collaborator.bump_pusher["ordos/feed"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/fisch"]
  to   = forgejo_repository_topics.listed["ordos/fisch"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/fisch"]
  to   = forgejo_repository_manual_merge.anvil["ordos/fisch"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/fisch"]
  to   = forgejo_repository_archive.listed["ordos/fisch"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/fisch"]
  to   = forgejo_branch_protection.listed["ordos/fisch"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/fisch"]
  to   = forgejo_branch_protection.bumped["ordos/fisch"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/fisch"]
  to   = forgejo_collaborator.bump_pusher["ordos/fisch"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/forgejo-management"]
  to   = forgejo_repository_topics.listed["ordos/forgejo-management"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/forgejo-management"]
  to   = forgejo_repository_manual_merge.anvil["ordos/forgejo-management"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/forgejo-management"]
  to   = forgejo_repository_archive.listed["ordos/forgejo-management"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/forgejo-management"]
  to   = forgejo_branch_protection.listed["ordos/forgejo-management"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/forgejo-management"]
  to   = forgejo_collaborator.bump_pusher["ordos/forgejo-management"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/fzt-automate"]
  to   = forgejo_repository_topics.listed["ordos/fzt-automate"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/fzt-automate"]
  to   = forgejo_repository_manual_merge.anvil["ordos/fzt-automate"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/fzt-automate"]
  to   = forgejo_repository_archive.listed["ordos/fzt-automate"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt-automate"]
  to   = forgejo_branch_protection.bumped["ordos/fzt-automate"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/fzt-automate"]
  to   = forgejo_collaborator.bump_pusher["ordos/fzt-automate"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/fzt-terminal"]
  to   = forgejo_repository_topics.listed["ordos/fzt-terminal"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/fzt-terminal"]
  to   = forgejo_repository_manual_merge.anvil["ordos/fzt-terminal"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/fzt-terminal"]
  to   = forgejo_repository_archive.listed["ordos/fzt-terminal"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/fzt-terminal"]
  to   = forgejo_branch_protection.bumped["ordos/fzt-terminal"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/fzt-terminal"]
  to   = forgejo_collaborator.bump_pusher["ordos/fzt-terminal"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/guitar-tabs"]
  to   = forgejo_repository_topics.listed["ordos/guitar-tabs"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/guitar-tabs"]
  to   = forgejo_repository_manual_merge.anvil["ordos/guitar-tabs"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/guitar-tabs"]
  to   = forgejo_repository_archive.listed["ordos/guitar-tabs"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/guitar-tabs"]
  to   = forgejo_branch_protection.bumped["ordos/guitar-tabs"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/guitar-tabs"]
  to   = forgejo_collaborator.bump_pusher["ordos/guitar-tabs"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/gvoice-tui"]
  to   = forgejo_repository_topics.listed["ordos/gvoice-tui"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/gvoice-tui"]
  to   = forgejo_repository_manual_merge.anvil["ordos/gvoice-tui"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/gvoice-tui"]
  to   = forgejo_repository_archive.listed["ordos/gvoice-tui"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/gvoice-tui"]
  to   = forgejo_branch_protection.bumped["ordos/gvoice-tui"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/gvoice-tui"]
  to   = forgejo_collaborator.bump_pusher["ordos/gvoice-tui"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/homesvc"]
  to   = forgejo_repository_topics.listed["ordos/homesvc"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/homesvc"]
  to   = forgejo_repository_manual_merge.anvil["ordos/homesvc"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/homesvc"]
  to   = forgejo_repository_archive.listed["ordos/homesvc"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/homesvc"]
  to   = forgejo_branch_protection.bumped["ordos/homesvc"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/homesvc"]
  to   = forgejo_collaborator.bump_pusher["ordos/homesvc"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/kb"]
  to   = forgejo_repository_topics.listed["ordos/kb"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/kb"]
  to   = forgejo_repository_manual_merge.anvil["ordos/kb"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/kb"]
  to   = forgejo_repository_archive.listed["ordos/kb"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/kb"]
  to   = forgejo_branch_protection.listed["ordos/kb"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/kb"]
  to   = forgejo_collaborator.bump_pusher["ordos/kb"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/at-protocol"]
  to   = forgejo_repository_topics.listed["ordos/language"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/at-protocol"]
  to   = forgejo_repository_manual_merge.anvil["ordos/language"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/at-protocol"]
  to   = forgejo_repository_archive.listed["ordos/language"]
}

# Through bumped, as every other library's listed rule runs: ordos/language's rule moves from
# bumped to listed itself once it leaves the Go suite (ORD-50), and a rule can be moved to
# from one place only.
moved {
  from = forgejo_branch_protection.listed["romaine-life/at-protocol"]
  to   = forgejo_branch_protection.bumped["romaine-life/at-protocol"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/at-protocol"]
  to   = forgejo_branch_protection.bumped["ordos/language"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/at-protocol"]
  to   = forgejo_collaborator.bump_pusher["ordos/language"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/looper"]
  to   = forgejo_repository_topics.listed["ordos/looper"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/looper"]
  to   = forgejo_repository_manual_merge.anvil["ordos/looper"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/looper"]
  to   = forgejo_repository_archive.listed["ordos/looper"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/looper"]
  to   = forgejo_branch_protection.listed["ordos/looper"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/looper"]
  to   = forgejo_branch_protection.bumped["ordos/looper"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/looper"]
  to   = forgejo_collaborator.bump_pusher["ordos/looper"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/menu-save"]
  to   = forgejo_repository_topics.listed["ordos/menu-save"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/menu-save"]
  to   = forgejo_repository_manual_merge.anvil["ordos/menu-save"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/menu-save"]
  to   = forgejo_repository_archive.listed["ordos/menu-save"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/menu-save"]
  to   = forgejo_branch_protection.bumped["ordos/menu-save"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/menu-save"]
  to   = forgejo_collaborator.bump_pusher["ordos/menu-save"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/nas"]
  to   = forgejo_repository_topics.listed["ordos/nas"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/nas"]
  to   = forgejo_repository_manual_merge.anvil["ordos/nas"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/nas"]
  to   = forgejo_repository_archive.listed["ordos/nas"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/nas"]
  to   = forgejo_branch_protection.bumped["ordos/nas"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/nas"]
  to   = forgejo_collaborator.bump_pusher["ordos/nas"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/owner-guard"]
  to   = forgejo_repository_topics.listed["ordos/owner-guard"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/owner-guard"]
  to   = forgejo_repository_manual_merge.anvil["ordos/owner-guard"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/owner-guard"]
  to   = forgejo_repository_archive.listed["ordos/owner-guard"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/owner-guard"]
  to   = forgejo_branch_protection.listed["ordos/owner-guard"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/owner-guard"]
  to   = forgejo_collaborator.bump_pusher["ordos/owner-guard"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/ozzy-mari-extravaganza"]
  to   = forgejo_repository_topics.listed["ordos/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/ozzy-mari-extravaganza"]
  to   = forgejo_repository_manual_merge.anvil["ordos/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/ozzy-mari-extravaganza"]
  to   = forgejo_repository_archive.listed["ordos/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/ozzy-mari-extravaganza"]
  to   = forgejo_branch_protection.bumped["ordos/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/ozzy-mari-extravaganza"]
  to   = forgejo_collaborator.bump_pusher["ordos/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/phone"]
  to   = forgejo_repository_topics.listed["ordos/phone"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/phone"]
  to   = forgejo_repository_manual_merge.anvil["ordos/phone"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/phone"]
  to   = forgejo_repository_archive.listed["ordos/phone"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/phone"]
  to   = forgejo_branch_protection.listed["ordos/phone"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/phone"]
  to   = forgejo_collaborator.bump_pusher["ordos/phone"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/tmux-preview"]
  to   = forgejo_repository_topics.listed["ordos/preview"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/tmux-preview"]
  to   = forgejo_repository_manual_merge.anvil["ordos/preview"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/tmux-preview"]
  to   = forgejo_repository_archive.listed["ordos/preview"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/tmux-preview"]
  to   = forgejo_branch_protection.bumped["ordos/preview"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/tmux-preview"]
  to   = forgejo_collaborator.bump_pusher["ordos/preview"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/prompt-links"]
  to   = forgejo_repository_topics.listed["ordos/prompt-links"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/prompt-links"]
  to   = forgejo_repository_manual_merge.anvil["ordos/prompt-links"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/prompt-links"]
  to   = forgejo_repository_archive.listed["ordos/prompt-links"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/prompt-links"]
  to   = forgejo_branch_protection.listed["ordos/prompt-links"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/prompt-links"]
  to   = forgejo_collaborator.bump_pusher["ordos/prompt-links"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/pull-request"]
  to   = forgejo_repository_topics.listed["ordos/pull-request"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/pull-request"]
  to   = forgejo_repository_manual_merge.anvil["ordos/pull-request"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/pull-request"]
  to   = forgejo_repository_archive.listed["ordos/pull-request"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/pull-request"]
  to   = forgejo_branch_protection.bumped["ordos/pull-request"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/pull-request"]
  to   = forgejo_collaborator.bump_pusher["ordos/pull-request"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/recorder"]
  to   = forgejo_repository_topics.listed["ordos/recorder"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/recorder"]
  to   = forgejo_repository_manual_merge.anvil["ordos/recorder"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/recorder"]
  to   = forgejo_repository_archive.listed["ordos/recorder"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/recorder"]
  to   = forgejo_branch_protection.bumped["ordos/recorder"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/recorder"]
  to   = forgejo_collaborator.bump_pusher["ordos/recorder"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/tmux-throwaway"]
  to   = forgejo_repository_topics.listed["ordos/replicant"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/tmux-throwaway"]
  to   = forgejo_repository_manual_merge.anvil["ordos/replicant"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/tmux-throwaway"]
  to   = forgejo_repository_archive.listed["ordos/replicant"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/tmux-throwaway"]
  to   = forgejo_branch_protection.bumped["ordos/replicant"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/tmux-throwaway"]
  to   = forgejo_collaborator.bump_pusher["ordos/replicant"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/repo-read"]
  to   = forgejo_repository_topics.listed["ordos/repo-read"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/repo-read"]
  to   = forgejo_repository_manual_merge.anvil["ordos/repo-read"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/repo-read"]
  to   = forgejo_repository_archive.listed["ordos/repo-read"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/repo-read"]
  to   = forgejo_branch_protection.bumped["ordos/repo-read"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/repo-read"]
  to   = forgejo_collaborator.bump_pusher["ordos/repo-read"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/router"]
  to   = forgejo_repository_topics.listed["ordos/router"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/router"]
  to   = forgejo_repository_manual_merge.anvil["ordos/router"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/router"]
  to   = forgejo_repository_archive.listed["ordos/router"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/router"]
  to   = forgejo_branch_protection.bumped["ordos/router"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/router"]
  to   = forgejo_collaborator.bump_pusher["ordos/router"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/search"]
  to   = forgejo_repository_topics.listed["ordos/search"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/search"]
  to   = forgejo_repository_manual_merge.anvil["ordos/search"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/search"]
  to   = forgejo_repository_archive.listed["ordos/search"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/search"]
  to   = forgejo_branch_protection.listed["ordos/search"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/search"]
  to   = forgejo_collaborator.bump_pusher["ordos/search"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/shows-remote"]
  to   = forgejo_repository_topics.listed["ordos/shows-remote"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/shows-remote"]
  to   = forgejo_repository_manual_merge.anvil["ordos/shows-remote"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/shows-remote"]
  to   = forgejo_repository_archive.listed["ordos/shows-remote"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/shows-remote"]
  to   = forgejo_branch_protection.listed["ordos/shows-remote"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/shows-remote"]
  to   = forgejo_branch_protection.bumped["ordos/shows-remote"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/shows-remote"]
  to   = forgejo_collaborator.bump_pusher["ordos/shows-remote"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/site-login"]
  to   = forgejo_repository_topics.listed["ordos/site-login"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/site-login"]
  to   = forgejo_repository_manual_merge.anvil["ordos/site-login"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/site-login"]
  to   = forgejo_repository_archive.listed["ordos/site-login"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/site-login"]
  to   = forgejo_branch_protection.listed["ordos/site-login"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/site-login"]
  to   = forgejo_branch_protection.bumped["ordos/site-login"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/site-login"]
  to   = forgejo_collaborator.bump_pusher["ordos/site-login"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/spotify-player"]
  to   = forgejo_repository_topics.listed["ordos/spotify-player"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/spotify-player"]
  to   = forgejo_repository_manual_merge.anvil["ordos/spotify-player"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/spotify-player"]
  to   = forgejo_repository_archive.listed["ordos/spotify-player"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/spotify-player"]
  to   = forgejo_branch_protection.listed["ordos/spotify-player"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/spotify-player"]
  to   = forgejo_branch_protection.bumped["ordos/spotify-player"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/spotify-player"]
  to   = forgejo_collaborator.bump_pusher["ordos/spotify-player"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/tmux-strip"]
  to   = forgejo_repository_topics.listed["ordos/strip"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/tmux-strip"]
  to   = forgejo_repository_manual_merge.anvil["ordos/strip"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/tmux-strip"]
  to   = forgejo_repository_archive.listed["ordos/strip"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/tmux-strip"]
  to   = forgejo_branch_protection.bumped["ordos/strip"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/tmux-strip"]
  to   = forgejo_collaborator.bump_pusher["ordos/strip"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/strip-owner"]
  to   = forgejo_repository_topics.listed["ordos/strip-owner"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/strip-owner"]
  to   = forgejo_repository_manual_merge.anvil["ordos/strip-owner"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/strip-owner"]
  to   = forgejo_repository_archive.listed["ordos/strip-owner"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/strip-owner"]
  to   = forgejo_branch_protection.bumped["ordos/strip-owner"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/strip-owner"]
  to   = forgejo_collaborator.bump_pusher["ordos/strip-owner"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/term-share"]
  to   = forgejo_repository_topics.listed["ordos/term-share"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/term-share"]
  to   = forgejo_repository_manual_merge.anvil["ordos/term-share"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/term-share"]
  to   = forgejo_repository_archive.listed["ordos/term-share"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/term-share"]
  to   = forgejo_branch_protection.bumped["ordos/term-share"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/term-share"]
  to   = forgejo_collaborator.bump_pusher["ordos/term-share"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/tuimail"]
  to   = forgejo_repository_topics.listed["ordos/tuimail"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/tuimail"]
  to   = forgejo_repository_manual_merge.anvil["ordos/tuimail"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/tuimail"]
  to   = forgejo_repository_archive.listed["ordos/tuimail"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/tuimail"]
  to   = forgejo_branch_protection.listed["ordos/tuimail"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/tuimail"]
  to   = forgejo_branch_protection.bumped["ordos/tuimail"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/tuimail"]
  to   = forgejo_collaborator.bump_pusher["ordos/tuimail"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/tuner"]
  to   = forgejo_repository_topics.listed["ordos/tuner"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/tuner"]
  to   = forgejo_repository_manual_merge.anvil["ordos/tuner"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/tuner"]
  to   = forgejo_repository_archive.listed["ordos/tuner"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/tuner"]
  to   = forgejo_branch_protection.listed["ordos/tuner"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/tuner"]
  to   = forgejo_branch_protection.bumped["ordos/tuner"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/tuner"]
  to   = forgejo_collaborator.bump_pusher["ordos/tuner"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/where-nelson"]
  to   = forgejo_repository_topics.listed["ordos/where-nelson"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/where-nelson"]
  to   = forgejo_repository_manual_merge.anvil["ordos/where-nelson"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/where-nelson"]
  to   = forgejo_repository_archive.listed["ordos/where-nelson"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/where-nelson"]
  to   = forgejo_branch_protection.listed["ordos/where-nelson"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/where-nelson"]
  to   = forgejo_collaborator.bump_pusher["ordos/where-nelson"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/at-terminal"]
  to   = forgejo_repository_topics.listed["ordos/window"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/at-terminal"]
  to   = forgejo_repository_manual_merge.anvil["ordos/window"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/at-terminal"]
  to   = forgejo_repository_archive.listed["ordos/window"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/at-terminal"]
  to   = forgejo_branch_protection.listed["ordos/window"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/at-terminal"]
  to   = forgejo_branch_protection.bumped["ordos/window"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/at-terminal"]
  to   = forgejo_collaborator.bump_pusher["ordos/window"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/window-shot"]
  to   = forgejo_repository_topics.listed["ordos/window-shot"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/window-shot"]
  to   = forgejo_repository_manual_merge.anvil["ordos/window-shot"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/window-shot"]
  to   = forgejo_repository_archive.listed["ordos/window-shot"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/window-shot"]
  to   = forgejo_branch_protection.bumped["ordos/window-shot"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/window-shot"]
  to   = forgejo_collaborator.bump_pusher["ordos/window-shot"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/work-item-management"]
  to   = forgejo_repository_topics.listed["ordos/work-item-management"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/work-item-management"]
  to   = forgejo_repository_manual_merge.anvil["ordos/work-item-management"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/work-item-management"]
  to   = forgejo_repository_archive.listed["ordos/work-item-management"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/work-item-management"]
  to   = forgejo_branch_protection.bumped["ordos/work-item-management"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/work-item-management"]
  to   = forgejo_collaborator.bump_pusher["ordos/work-item-management"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/worktree"]
  to   = forgejo_repository_topics.listed["ordos/worktree"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["romaine-life/worktree"]
  to   = forgejo_repository_manual_merge.anvil["ordos/worktree"]
}

moved {
  from = forgejo_repository_archive.listed["romaine-life/worktree"]
  to   = forgejo_repository_archive.listed["ordos/worktree"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/worktree"]
  to   = forgejo_branch_protection.listed["ordos/worktree"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/worktree"]
  to   = forgejo_collaborator.bump_pusher["ordos/worktree"]
}

moved {
  from = forgejo_repository_topics.listed["nelsong6/at-tmux"]
  to   = forgejo_repository_topics.listed["ordos/sessions"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["nelsong6/at-tmux"]
  to   = forgejo_repository_manual_merge.anvil["ordos/sessions"]
}

moved {
  from = forgejo_repository_archive.listed["nelsong6/at-tmux"]
  to   = forgejo_repository_archive.listed["ordos/sessions"]
}

moved {
  from = forgejo_branch_protection.listed["nelsong6/at-tmux"]
  to   = forgejo_branch_protection.listed["ordos/sessions"]
}

moved {
  from = forgejo_branch_protection.bumped["nelsong6/at-tmux"]
  to   = forgejo_branch_protection.bumped["ordos/sessions"]
}

moved {
  from = forgejo_collaborator.bump_pusher["nelsong6/at-tmux"]
  to   = forgejo_collaborator.bump_pusher["ordos/sessions"]
}

moved {
  from = azuread_application_federated_identity_credential.forgejo_ci_main["romaine-life/ambience"]
  to   = azuread_application_federated_identity_credential.forgejo_ci_main["ordos/ambience"]
}

moved {
  from = azuread_application_federated_identity_credential.forgejo_ci_pr["romaine-life/ambience"]
  to   = azuread_application_federated_identity_credential.forgejo_ci_pr["ordos/ambience"]
}

moved {
  from = azuread_application_federated_identity_credential.forgejo_ci_main["romaine-life/auth"]
  to   = azuread_application_federated_identity_credential.forgejo_ci_main["ordos/auth"]
}

moved {
  from = azuread_application_federated_identity_credential.forgejo_ci_pr["romaine-life/auth"]
  to   = azuread_application_federated_identity_credential.forgejo_ci_pr["ordos/auth"]
}
