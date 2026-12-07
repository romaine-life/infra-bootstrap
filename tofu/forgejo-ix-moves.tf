# The repositories that move from the Forgejo organization ordos into ix (ORD-78, ORD-62; kb
# world-named-ordos): the world is named for the planet Ix, not the house Ordos, so the
# organization is ix and ordos/ordos becomes ix/ix. Each moves by forgejo-management transfer,
# which keeps the repository's ID, so its protection and merge-queue's push right, keyed by it,
# are the same objects under the new key; the topics, manual merge and archive resources follow
# through the old address's redirect, as forgejo-ordos-moves.tf's did. A block whose old
# instance isn't in state (a repository with no archive, say) moves nothing, and an instance an
# earlier block already moves elsewhere (listed to bumped, below in forgejo-repositories.tf) is
# followed there by its bumped block.

moved {
  from = forgejo_repository_topics.listed["ordos/agent-guidance"]
  to   = forgejo_repository_topics.listed["ix/agent-guidance"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/agent-guidance"]
  to   = forgejo_repository_manual_merge.anvil["ix/agent-guidance"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/agent-guidance"]
  to   = forgejo_repository_archive.listed["ix/agent-guidance"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/agent-guidance"]
  to   = forgejo_branch_protection.listed["ix/agent-guidance"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/agent-guidance"]
  to   = forgejo_branch_protection.bumped["ix/agent-guidance"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/agent-guidance"]
  to   = forgejo_collaborator.bump_pusher["ix/agent-guidance"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/ambience"]
  to   = forgejo_repository_topics.listed["ix/ambience"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/ambience"]
  to   = forgejo_repository_manual_merge.anvil["ix/ambience"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/ambience"]
  to   = forgejo_repository_archive.listed["ix/ambience"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/ambience"]
  to   = forgejo_branch_protection.listed["ix/ambience"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/ambience"]
  to   = forgejo_branch_protection.bumped["ix/ambience"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/ambience"]
  to   = forgejo_collaborator.bump_pusher["ix/ambience"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/codexguidance"]
  to   = forgejo_repository_topics.listed["ix/codexguidance"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/codexguidance"]
  to   = forgejo_repository_manual_merge.anvil["ix/codexguidance"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/codexguidance"]
  to   = forgejo_repository_archive.listed["ix/codexguidance"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/codexguidance"]
  to   = forgejo_branch_protection.listed["ix/codexguidance"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/codexguidance"]
  to   = forgejo_branch_protection.bumped["ix/codexguidance"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/codexguidance"]
  to   = forgejo_collaborator.bump_pusher["ix/codexguidance"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/owner-guard"]
  to   = forgejo_repository_topics.listed["ix/owner-guard"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/owner-guard"]
  to   = forgejo_repository_manual_merge.anvil["ix/owner-guard"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/owner-guard"]
  to   = forgejo_repository_archive.listed["ix/owner-guard"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/owner-guard"]
  to   = forgejo_branch_protection.listed["ix/owner-guard"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/owner-guard"]
  to   = forgejo_branch_protection.bumped["ix/owner-guard"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/owner-guard"]
  to   = forgejo_collaborator.bump_pusher["ix/owner-guard"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/prompt-links"]
  to   = forgejo_repository_topics.listed["ix/prompt-links"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/prompt-links"]
  to   = forgejo_repository_manual_merge.anvil["ix/prompt-links"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/prompt-links"]
  to   = forgejo_repository_archive.listed["ix/prompt-links"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/prompt-links"]
  to   = forgejo_branch_protection.listed["ix/prompt-links"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/prompt-links"]
  to   = forgejo_branch_protection.bumped["ix/prompt-links"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/prompt-links"]
  to   = forgejo_collaborator.bump_pusher["ix/prompt-links"]
}
