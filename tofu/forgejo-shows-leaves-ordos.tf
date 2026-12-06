# shows leaves the ordos organization (SHOWS-36, Nelson 2026-12-05; kb shows-outside-ordos-control-in):
# the Shows player is past ordos's fence, so ordos/shows went back to nelsong6/shows, and the
# crate ordos uses from it is its own library, ordos/shows-control. The transfer keeps the
# repository's ID; these blocks follow it to its key here, as forgejo-ordos-moves.tf's did
# into ordos (whose shows blocks this replaces, since a move back would be a cycle).

moved {
  from = forgejo_repository_topics.listed["ordos/shows"]
  to   = forgejo_repository_topics.listed["nelsong6/shows"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/shows"]
  to   = forgejo_repository_manual_merge.anvil["nelsong6/shows"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/shows"]
  to   = forgejo_repository_archive.listed["nelsong6/shows"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/shows"]
  to   = forgejo_branch_protection.listed["nelsong6/shows"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/shows"]
  to   = forgejo_branch_protection.bumped["nelsong6/shows"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/shows"]
  to   = forgejo_collaborator.bump_pusher["nelsong6/shows"]
}
