# fzt-frontend leaves the ordos organization and the world (ORD-81, ORD-72; kb
# world-members-no-cluster-images): the menu service is a cluster service, so it went back to
# romaine-life/fzt-frontend, where it was before ORD-23, and its Rust crate, whose one user was
# fzt-automate, moved into fzt-automate (ORD-80). The transfer keeps the repository's ID; these
# blocks follow it to its key here, as forgejo-ordos-moves.tf's did into ordos (whose
# fzt-frontend blocks this replaces, since a move back would be a cycle). With its anvil topics
# and world flag gone, its protection moves from bumped to listed, and anvil's manual merge and
# push right follow it to the new key, where tofu removes them.

moved {
  from = forgejo_repository_topics.listed["ordos/fzt-frontend"]
  to   = forgejo_repository_topics.listed["romaine-life/fzt-frontend"]
}

# anvil's manual-merge setting leaves state without a write: deleting it names the repository by
# the address in state (ordos/fzt-frontend), and Forgejo answers a write to a moved repository with
# 301, so every apply failed (run 1268). fzt-frontend isn't anvil's any more; the setting can stay
# on the repository. Either key may be the one in state, so both are released.
removed {
  from = forgejo_repository_manual_merge.anvil["ordos/fzt-frontend"]
  lifecycle {
    destroy = false
  }
}

removed {
  from = forgejo_repository_manual_merge.anvil["romaine-life/fzt-frontend"]
  lifecycle {
    destroy = false
  }
}

moved {
  from = forgejo_repository_archive.listed["ordos/fzt-frontend"]
  to   = forgejo_repository_archive.listed["romaine-life/fzt-frontend"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/fzt-frontend"]
  to   = forgejo_branch_protection.listed["romaine-life/fzt-frontend"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/fzt-frontend"]
  to   = forgejo_collaborator.bump_pusher["romaine-life/fzt-frontend"]
}
