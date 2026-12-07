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

# The world (ORD-78): every world repository, ordos/ordos becoming ix/ix; fzt-frontend left the
# move, going from ordos to romaine-life (ORD-81).

moved {
  from = forgejo_repository_topics.listed["ordos/sessions"]
  to   = forgejo_repository_topics.listed["ix/sessions"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/sessions"]
  to   = forgejo_repository_manual_merge.anvil["ix/sessions"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/sessions"]
  to   = forgejo_repository_archive.listed["ix/sessions"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/sessions"]
  to   = forgejo_branch_protection.listed["ix/sessions"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/sessions"]
  to   = forgejo_branch_protection.bumped["ix/sessions"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/sessions"]
  to   = forgejo_collaborator.bump_pusher["ix/sessions"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/platform"]
  to   = forgejo_repository_topics.listed["ix/platform"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/platform"]
  to   = forgejo_repository_manual_merge.anvil["ix/platform"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/platform"]
  to   = forgejo_repository_archive.listed["ix/platform"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/platform"]
  to   = forgejo_branch_protection.listed["ix/platform"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/platform"]
  to   = forgejo_branch_protection.bumped["ix/platform"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/platform"]
  to   = forgejo_collaborator.bump_pusher["ix/platform"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/flight"]
  to   = forgejo_repository_topics.listed["ix/flight"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/flight"]
  to   = forgejo_repository_manual_merge.anvil["ix/flight"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/flight"]
  to   = forgejo_repository_archive.listed["ix/flight"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/flight"]
  to   = forgejo_branch_protection.listed["ix/flight"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/flight"]
  to   = forgejo_branch_protection.bumped["ix/flight"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/flight"]
  to   = forgejo_collaborator.bump_pusher["ix/flight"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/roles"]
  to   = forgejo_repository_topics.listed["ix/roles"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/roles"]
  to   = forgejo_repository_manual_merge.anvil["ix/roles"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/roles"]
  to   = forgejo_repository_archive.listed["ix/roles"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/roles"]
  to   = forgejo_branch_protection.listed["ix/roles"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/roles"]
  to   = forgejo_branch_protection.bumped["ix/roles"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/roles"]
  to   = forgejo_collaborator.bump_pusher["ix/roles"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/requests"]
  to   = forgejo_repository_topics.listed["ix/requests"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/requests"]
  to   = forgejo_repository_manual_merge.anvil["ix/requests"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/requests"]
  to   = forgejo_repository_archive.listed["ix/requests"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/requests"]
  to   = forgejo_branch_protection.listed["ix/requests"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/requests"]
  to   = forgejo_branch_protection.bumped["ix/requests"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/requests"]
  to   = forgejo_collaborator.bump_pusher["ix/requests"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/move"]
  to   = forgejo_repository_topics.listed["ix/move"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/move"]
  to   = forgejo_repository_manual_merge.anvil["ix/move"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/move"]
  to   = forgejo_repository_archive.listed["ix/move"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/move"]
  to   = forgejo_branch_protection.listed["ix/move"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/move"]
  to   = forgejo_branch_protection.bumped["ix/move"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/move"]
  to   = forgejo_collaborator.bump_pusher["ix/move"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/entry"]
  to   = forgejo_repository_topics.listed["ix/entry"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/entry"]
  to   = forgejo_repository_manual_merge.anvil["ix/entry"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/entry"]
  to   = forgejo_repository_archive.listed["ix/entry"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/entry"]
  to   = forgejo_branch_protection.listed["ix/entry"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/entry"]
  to   = forgejo_branch_protection.bumped["ix/entry"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/entry"]
  to   = forgejo_collaborator.bump_pusher["ix/entry"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/install"]
  to   = forgejo_repository_topics.listed["ix/install"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/install"]
  to   = forgejo_repository_manual_merge.anvil["ix/install"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/install"]
  to   = forgejo_repository_archive.listed["ix/install"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/install"]
  to   = forgejo_branch_protection.listed["ix/install"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/install"]
  to   = forgejo_branch_protection.bumped["ix/install"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/install"]
  to   = forgejo_collaborator.bump_pusher["ix/install"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/assemble"]
  to   = forgejo_repository_topics.listed["ix/assemble"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/assemble"]
  to   = forgejo_repository_manual_merge.anvil["ix/assemble"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/assemble"]
  to   = forgejo_repository_archive.listed["ix/assemble"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/assemble"]
  to   = forgejo_branch_protection.listed["ix/assemble"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/assemble"]
  to   = forgejo_branch_protection.bumped["ix/assemble"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/assemble"]
  to   = forgejo_collaborator.bump_pusher["ix/assemble"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/launcher"]
  to   = forgejo_repository_topics.listed["ix/launcher"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/launcher"]
  to   = forgejo_repository_manual_merge.anvil["ix/launcher"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/launcher"]
  to   = forgejo_repository_archive.listed["ix/launcher"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/launcher"]
  to   = forgejo_branch_protection.listed["ix/launcher"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/launcher"]
  to   = forgejo_branch_protection.bumped["ix/launcher"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/launcher"]
  to   = forgejo_collaborator.bump_pusher["ix/launcher"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/shell"]
  to   = forgejo_repository_topics.listed["ix/shell"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/shell"]
  to   = forgejo_repository_manual_merge.anvil["ix/shell"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/shell"]
  to   = forgejo_repository_archive.listed["ix/shell"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/shell"]
  to   = forgejo_branch_protection.listed["ix/shell"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/shell"]
  to   = forgejo_branch_protection.bumped["ix/shell"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/shell"]
  to   = forgejo_collaborator.bump_pusher["ix/shell"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/starship"]
  to   = forgejo_repository_topics.listed["ix/starship"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/starship"]
  to   = forgejo_repository_manual_merge.anvil["ix/starship"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/starship"]
  to   = forgejo_repository_archive.listed["ix/starship"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/starship"]
  to   = forgejo_branch_protection.listed["ix/starship"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/starship"]
  to   = forgejo_branch_protection.bumped["ix/starship"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/starship"]
  to   = forgejo_collaborator.bump_pusher["ix/starship"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/zoxide"]
  to   = forgejo_repository_topics.listed["ix/zoxide"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/zoxide"]
  to   = forgejo_repository_manual_merge.anvil["ix/zoxide"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/zoxide"]
  to   = forgejo_repository_archive.listed["ix/zoxide"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/zoxide"]
  to   = forgejo_branch_protection.listed["ix/zoxide"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/zoxide"]
  to   = forgejo_branch_protection.bumped["ix/zoxide"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/zoxide"]
  to   = forgejo_collaborator.bump_pusher["ix/zoxide"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/atuin"]
  to   = forgejo_repository_topics.listed["ix/atuin"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/atuin"]
  to   = forgejo_repository_manual_merge.anvil["ix/atuin"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/atuin"]
  to   = forgejo_repository_archive.listed["ix/atuin"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/atuin"]
  to   = forgejo_branch_protection.listed["ix/atuin"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/atuin"]
  to   = forgejo_branch_protection.bumped["ix/atuin"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/atuin"]
  to   = forgejo_collaborator.bump_pusher["ix/atuin"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/ripgrep"]
  to   = forgejo_repository_topics.listed["ix/ripgrep"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/ripgrep"]
  to   = forgejo_repository_manual_merge.anvil["ix/ripgrep"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/ripgrep"]
  to   = forgejo_repository_archive.listed["ix/ripgrep"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/ripgrep"]
  to   = forgejo_branch_protection.listed["ix/ripgrep"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/ripgrep"]
  to   = forgejo_branch_protection.bumped["ix/ripgrep"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/ripgrep"]
  to   = forgejo_collaborator.bump_pusher["ix/ripgrep"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/lsd"]
  to   = forgejo_repository_topics.listed["ix/lsd"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/lsd"]
  to   = forgejo_repository_manual_merge.anvil["ix/lsd"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/lsd"]
  to   = forgejo_repository_archive.listed["ix/lsd"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/lsd"]
  to   = forgejo_branch_protection.listed["ix/lsd"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/lsd"]
  to   = forgejo_branch_protection.bumped["ix/lsd"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/lsd"]
  to   = forgejo_collaborator.bump_pusher["ix/lsd"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/bat"]
  to   = forgejo_repository_topics.listed["ix/bat"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/bat"]
  to   = forgejo_repository_manual_merge.anvil["ix/bat"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/bat"]
  to   = forgejo_repository_archive.listed["ix/bat"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/bat"]
  to   = forgejo_branch_protection.listed["ix/bat"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/bat"]
  to   = forgejo_branch_protection.bumped["ix/bat"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/bat"]
  to   = forgejo_collaborator.bump_pusher["ix/bat"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/ordos"]
  to   = forgejo_repository_topics.listed["ix/ix"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/ordos"]
  to   = forgejo_repository_manual_merge.anvil["ix/ix"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/ordos"]
  to   = forgejo_repository_archive.listed["ix/ix"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/ordos"]
  to   = forgejo_branch_protection.listed["ix/ix"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/ordos"]
  to   = forgejo_branch_protection.bumped["ix/ix"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/ordos"]
  to   = forgejo_collaborator.bump_pusher["ix/ix"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/fisch"]
  to   = forgejo_repository_topics.listed["ix/fisch"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/fisch"]
  to   = forgejo_repository_manual_merge.anvil["ix/fisch"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/fisch"]
  to   = forgejo_repository_archive.listed["ix/fisch"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/fisch"]
  to   = forgejo_branch_protection.listed["ix/fisch"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/fisch"]
  to   = forgejo_branch_protection.bumped["ix/fisch"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/fisch"]
  to   = forgejo_collaborator.bump_pusher["ix/fisch"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/looper"]
  to   = forgejo_repository_topics.listed["ix/looper"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/looper"]
  to   = forgejo_repository_manual_merge.anvil["ix/looper"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/looper"]
  to   = forgejo_repository_archive.listed["ix/looper"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/looper"]
  to   = forgejo_branch_protection.listed["ix/looper"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/looper"]
  to   = forgejo_branch_protection.bumped["ix/looper"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/looper"]
  to   = forgejo_collaborator.bump_pusher["ix/looper"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/music-core"]
  to   = forgejo_repository_topics.listed["ix/music-core"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/music-core"]
  to   = forgejo_repository_manual_merge.anvil["ix/music-core"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/music-core"]
  to   = forgejo_repository_archive.listed["ix/music-core"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/music-core"]
  to   = forgejo_branch_protection.bumped["ix/music-core"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/music-core"]
  to   = forgejo_collaborator.bump_pusher["ix/music-core"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/shows-control"]
  to   = forgejo_repository_topics.listed["ix/shows-control"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/shows-control"]
  to   = forgejo_repository_manual_merge.anvil["ix/shows-control"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/shows-control"]
  to   = forgejo_repository_archive.listed["ix/shows-control"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/shows-control"]
  to   = forgejo_branch_protection.bumped["ix/shows-control"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/shows-control"]
  to   = forgejo_collaborator.bump_pusher["ix/shows-control"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/shows-remote"]
  to   = forgejo_repository_topics.listed["ix/shows-remote"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/shows-remote"]
  to   = forgejo_repository_manual_merge.anvil["ix/shows-remote"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/shows-remote"]
  to   = forgejo_repository_archive.listed["ix/shows-remote"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/shows-remote"]
  to   = forgejo_branch_protection.listed["ix/shows-remote"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/shows-remote"]
  to   = forgejo_branch_protection.bumped["ix/shows-remote"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/shows-remote"]
  to   = forgejo_collaborator.bump_pusher["ix/shows-remote"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/spotify-player"]
  to   = forgejo_repository_topics.listed["ix/spotify-player"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/spotify-player"]
  to   = forgejo_repository_manual_merge.anvil["ix/spotify-player"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/spotify-player"]
  to   = forgejo_repository_archive.listed["ix/spotify-player"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/spotify-player"]
  to   = forgejo_branch_protection.listed["ix/spotify-player"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/spotify-player"]
  to   = forgejo_branch_protection.bumped["ix/spotify-player"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/spotify-player"]
  to   = forgejo_collaborator.bump_pusher["ix/spotify-player"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/tuner"]
  to   = forgejo_repository_topics.listed["ix/tuner"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/tuner"]
  to   = forgejo_repository_manual_merge.anvil["ix/tuner"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/tuner"]
  to   = forgejo_repository_archive.listed["ix/tuner"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/tuner"]
  to   = forgejo_branch_protection.listed["ix/tuner"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/tuner"]
  to   = forgejo_branch_protection.bumped["ix/tuner"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/tuner"]
  to   = forgejo_collaborator.bump_pusher["ix/tuner"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/alertstate"]
  to   = forgejo_repository_topics.listed["ix/alertstate"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/alertstate"]
  to   = forgejo_repository_manual_merge.anvil["ix/alertstate"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/alertstate"]
  to   = forgejo_repository_archive.listed["ix/alertstate"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/alertstate"]
  to   = forgejo_branch_protection.listed["ix/alertstate"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/alertstate"]
  to   = forgejo_branch_protection.bumped["ix/alertstate"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/alertstate"]
  to   = forgejo_collaborator.bump_pusher["ix/alertstate"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/at-app"]
  to   = forgejo_repository_topics.listed["ix/at-app"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/at-app"]
  to   = forgejo_repository_manual_merge.anvil["ix/at-app"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/at-app"]
  to   = forgejo_repository_archive.listed["ix/at-app"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/at-app"]
  to   = forgejo_branch_protection.bumped["ix/at-app"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/at-app"]
  to   = forgejo_collaborator.bump_pusher["ix/at-app"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/at-claude"]
  to   = forgejo_repository_topics.listed["ix/at-claude"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/at-claude"]
  to   = forgejo_repository_manual_merge.anvil["ix/at-claude"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/at-claude"]
  to   = forgejo_repository_archive.listed["ix/at-claude"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/at-claude"]
  to   = forgejo_branch_protection.listed["ix/at-claude"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/at-claude"]
  to   = forgejo_branch_protection.bumped["ix/at-claude"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/at-claude"]
  to   = forgejo_collaborator.bump_pusher["ix/at-claude"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/language"]
  to   = forgejo_repository_topics.listed["ix/language"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/language"]
  to   = forgejo_repository_manual_merge.anvil["ix/language"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/language"]
  to   = forgejo_repository_archive.listed["ix/language"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/language"]
  to   = forgejo_branch_protection.bumped["ix/language"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/language"]
  to   = forgejo_collaborator.bump_pusher["ix/language"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/window"]
  to   = forgejo_repository_topics.listed["ix/window"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/window"]
  to   = forgejo_repository_manual_merge.anvil["ix/window"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/window"]
  to   = forgejo_repository_archive.listed["ix/window"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/window"]
  to   = forgejo_branch_protection.listed["ix/window"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/window"]
  to   = forgejo_branch_protection.bumped["ix/window"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/window"]
  to   = forgejo_collaborator.bump_pusher["ix/window"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/attend"]
  to   = forgejo_repository_topics.listed["ix/attend"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/attend"]
  to   = forgejo_repository_manual_merge.anvil["ix/attend"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/attend"]
  to   = forgejo_repository_archive.listed["ix/attend"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/attend"]
  to   = forgejo_branch_protection.bumped["ix/attend"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/attend"]
  to   = forgejo_collaborator.bump_pusher["ix/attend"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/auth"]
  to   = forgejo_repository_topics.listed["ix/auth"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/auth"]
  to   = forgejo_repository_manual_merge.anvil["ix/auth"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/auth"]
  to   = forgejo_repository_archive.listed["ix/auth"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/auth"]
  to   = forgejo_branch_protection.listed["ix/auth"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/auth"]
  to   = forgejo_branch_protection.bumped["ix/auth"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/auth"]
  to   = forgejo_collaborator.bump_pusher["ix/auth"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/auth-client"]
  to   = forgejo_repository_topics.listed["ix/auth-client"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/auth-client"]
  to   = forgejo_repository_manual_merge.anvil["ix/auth-client"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/auth-client"]
  to   = forgejo_repository_archive.listed["ix/auth-client"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/auth-client"]
  to   = forgejo_branch_protection.listed["ix/auth-client"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/auth-client"]
  to   = forgejo_branch_protection.bumped["ix/auth-client"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/auth-client"]
  to   = forgejo_collaborator.bump_pusher["ix/auth-client"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/browser-test"]
  to   = forgejo_repository_topics.listed["ix/browser-test"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/browser-test"]
  to   = forgejo_repository_manual_merge.anvil["ix/browser-test"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/browser-test"]
  to   = forgejo_repository_archive.listed["ix/browser-test"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/browser-test"]
  to   = forgejo_branch_protection.listed["ix/browser-test"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/browser-test"]
  to   = forgejo_branch_protection.bumped["ix/browser-test"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/browser-test"]
  to   = forgejo_collaborator.bump_pusher["ix/browser-test"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/buildinfo"]
  to   = forgejo_repository_topics.listed["ix/buildinfo"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/buildinfo"]
  to   = forgejo_repository_manual_merge.anvil["ix/buildinfo"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/buildinfo"]
  to   = forgejo_repository_archive.listed["ix/buildinfo"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/buildinfo"]
  to   = forgejo_branch_protection.listed["ix/buildinfo"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/buildinfo"]
  to   = forgejo_branch_protection.bumped["ix/buildinfo"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/buildinfo"]
  to   = forgejo_collaborator.bump_pusher["ix/buildinfo"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/claude-pane"]
  to   = forgejo_repository_topics.listed["ix/claude-pane"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/claude-pane"]
  to   = forgejo_repository_manual_merge.anvil["ix/claude-pane"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/claude-pane"]
  to   = forgejo_repository_archive.listed["ix/claude-pane"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/claude-pane"]
  to   = forgejo_branch_protection.listed["ix/claude-pane"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/claude-pane"]
  to   = forgejo_branch_protection.bumped["ix/claude-pane"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/claude-pane"]
  to   = forgejo_collaborator.bump_pusher["ix/claude-pane"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/claudeplugin"]
  to   = forgejo_repository_topics.listed["ix/claudeplugin"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/claudeplugin"]
  to   = forgejo_repository_manual_merge.anvil["ix/claudeplugin"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/claudeplugin"]
  to   = forgejo_repository_archive.listed["ix/claudeplugin"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/claudeplugin"]
  to   = forgejo_branch_protection.bumped["ix/claudeplugin"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/claudeplugin"]
  to   = forgejo_collaborator.bump_pusher["ix/claudeplugin"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/cluster"]
  to   = forgejo_repository_topics.listed["ix/cluster"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/cluster"]
  to   = forgejo_repository_manual_merge.anvil["ix/cluster"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/cluster"]
  to   = forgejo_repository_archive.listed["ix/cluster"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/cluster"]
  to   = forgejo_branch_protection.bumped["ix/cluster"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/cluster"]
  to   = forgejo_collaborator.bump_pusher["ix/cluster"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/composer"]
  to   = forgejo_repository_topics.listed["ix/composer"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/composer"]
  to   = forgejo_repository_manual_merge.anvil["ix/composer"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/composer"]
  to   = forgejo_repository_archive.listed["ix/composer"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/composer"]
  to   = forgejo_branch_protection.bumped["ix/composer"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/composer"]
  to   = forgejo_collaborator.bump_pusher["ix/composer"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/feed"]
  to   = forgejo_repository_topics.listed["ix/feed"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/feed"]
  to   = forgejo_repository_manual_merge.anvil["ix/feed"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/feed"]
  to   = forgejo_repository_archive.listed["ix/feed"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/feed"]
  to   = forgejo_branch_protection.listed["ix/feed"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/feed"]
  to   = forgejo_branch_protection.bumped["ix/feed"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/feed"]
  to   = forgejo_collaborator.bump_pusher["ix/feed"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/feed-client"]
  to   = forgejo_repository_topics.listed["ix/feed-client"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/feed-client"]
  to   = forgejo_repository_manual_merge.anvil["ix/feed-client"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/feed-client"]
  to   = forgejo_repository_archive.listed["ix/feed-client"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/feed-client"]
  to   = forgejo_branch_protection.listed["ix/feed-client"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/feed-client"]
  to   = forgejo_branch_protection.bumped["ix/feed-client"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/feed-client"]
  to   = forgejo_collaborator.bump_pusher["ix/feed-client"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/forgejo-api"]
  to   = forgejo_repository_topics.listed["ix/forgejo-api"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/forgejo-api"]
  to   = forgejo_repository_manual_merge.anvil["ix/forgejo-api"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/forgejo-api"]
  to   = forgejo_repository_archive.listed["ix/forgejo-api"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/forgejo-api"]
  to   = forgejo_branch_protection.bumped["ix/forgejo-api"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/forgejo-api"]
  to   = forgejo_collaborator.bump_pusher["ix/forgejo-api"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/forgejo-management"]
  to   = forgejo_repository_topics.listed["ix/forgejo-management"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/forgejo-management"]
  to   = forgejo_repository_manual_merge.anvil["ix/forgejo-management"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/forgejo-management"]
  to   = forgejo_repository_archive.listed["ix/forgejo-management"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/forgejo-management"]
  to   = forgejo_branch_protection.listed["ix/forgejo-management"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/forgejo-management"]
  to   = forgejo_branch_protection.bumped["ix/forgejo-management"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/forgejo-management"]
  to   = forgejo_collaborator.bump_pusher["ix/forgejo-management"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/fzt"]
  to   = forgejo_repository_topics.listed["ix/fzt"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/fzt"]
  to   = forgejo_repository_manual_merge.anvil["ix/fzt"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/fzt"]
  to   = forgejo_repository_archive.listed["ix/fzt"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/fzt"]
  to   = forgejo_branch_protection.bumped["ix/fzt"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/fzt"]
  to   = forgejo_collaborator.bump_pusher["ix/fzt"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/fzt-automate"]
  to   = forgejo_repository_topics.listed["ix/fzt-automate"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/fzt-automate"]
  to   = forgejo_repository_manual_merge.anvil["ix/fzt-automate"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/fzt-automate"]
  to   = forgejo_repository_archive.listed["ix/fzt-automate"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/fzt-automate"]
  to   = forgejo_branch_protection.listed["ix/fzt-automate"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/fzt-automate"]
  to   = forgejo_branch_protection.bumped["ix/fzt-automate"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/fzt-automate"]
  to   = forgejo_collaborator.bump_pusher["ix/fzt-automate"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/fzt-terminal"]
  to   = forgejo_repository_topics.listed["ix/fzt-terminal"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/fzt-terminal"]
  to   = forgejo_repository_manual_merge.anvil["ix/fzt-terminal"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/fzt-terminal"]
  to   = forgejo_repository_archive.listed["ix/fzt-terminal"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/fzt-terminal"]
  to   = forgejo_branch_protection.listed["ix/fzt-terminal"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/fzt-terminal"]
  to   = forgejo_branch_protection.bumped["ix/fzt-terminal"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/fzt-terminal"]
  to   = forgejo_collaborator.bump_pusher["ix/fzt-terminal"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/goflag"]
  to   = forgejo_repository_topics.listed["ix/goflag"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/goflag"]
  to   = forgejo_repository_manual_merge.anvil["ix/goflag"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/goflag"]
  to   = forgejo_repository_archive.listed["ix/goflag"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/goflag"]
  to   = forgejo_branch_protection.bumped["ix/goflag"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/goflag"]
  to   = forgejo_collaborator.bump_pusher["ix/goflag"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/gojson"]
  to   = forgejo_repository_topics.listed["ix/gojson"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/gojson"]
  to   = forgejo_repository_manual_merge.anvil["ix/gojson"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/gojson"]
  to   = forgejo_repository_archive.listed["ix/gojson"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/gojson"]
  to   = forgejo_branch_protection.bumped["ix/gojson"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/gojson"]
  to   = forgejo_collaborator.bump_pusher["ix/gojson"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/goos"]
  to   = forgejo_repository_topics.listed["ix/goos"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/goos"]
  to   = forgejo_repository_manual_merge.anvil["ix/goos"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/goos"]
  to   = forgejo_repository_archive.listed["ix/goos"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/goos"]
  to   = forgejo_branch_protection.bumped["ix/goos"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/goos"]
  to   = forgejo_collaborator.bump_pusher["ix/goos"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/gopath"]
  to   = forgejo_repository_topics.listed["ix/gopath"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/gopath"]
  to   = forgejo_repository_manual_merge.anvil["ix/gopath"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/gopath"]
  to   = forgejo_repository_archive.listed["ix/gopath"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/gopath"]
  to   = forgejo_branch_protection.bumped["ix/gopath"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/gopath"]
  to   = forgejo_collaborator.bump_pusher["ix/gopath"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/gostrings"]
  to   = forgejo_repository_topics.listed["ix/gostrings"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/gostrings"]
  to   = forgejo_repository_manual_merge.anvil["ix/gostrings"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/gostrings"]
  to   = forgejo_repository_archive.listed["ix/gostrings"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/gostrings"]
  to   = forgejo_branch_protection.bumped["ix/gostrings"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/gostrings"]
  to   = forgejo_collaborator.bump_pusher["ix/gostrings"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/gotime"]
  to   = forgejo_repository_topics.listed["ix/gotime"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/gotime"]
  to   = forgejo_repository_manual_merge.anvil["ix/gotime"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/gotime"]
  to   = forgejo_repository_archive.listed["ix/gotime"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/gotime"]
  to   = forgejo_branch_protection.bumped["ix/gotime"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/gotime"]
  to   = forgejo_collaborator.bump_pusher["ix/gotime"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/guitar-tabs"]
  to   = forgejo_repository_topics.listed["ix/guitar-tabs"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/guitar-tabs"]
  to   = forgejo_repository_manual_merge.anvil["ix/guitar-tabs"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/guitar-tabs"]
  to   = forgejo_repository_archive.listed["ix/guitar-tabs"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/guitar-tabs"]
  to   = forgejo_branch_protection.listed["ix/guitar-tabs"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/guitar-tabs"]
  to   = forgejo_branch_protection.bumped["ix/guitar-tabs"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/guitar-tabs"]
  to   = forgejo_collaborator.bump_pusher["ix/guitar-tabs"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/gvoice-tui"]
  to   = forgejo_repository_topics.listed["ix/gvoice-tui"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/gvoice-tui"]
  to   = forgejo_repository_manual_merge.anvil["ix/gvoice-tui"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/gvoice-tui"]
  to   = forgejo_repository_archive.listed["ix/gvoice-tui"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/gvoice-tui"]
  to   = forgejo_branch_protection.listed["ix/gvoice-tui"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/gvoice-tui"]
  to   = forgejo_branch_protection.bumped["ix/gvoice-tui"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/gvoice-tui"]
  to   = forgejo_collaborator.bump_pusher["ix/gvoice-tui"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/homesvc"]
  to   = forgejo_repository_topics.listed["ix/homesvc"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/homesvc"]
  to   = forgejo_repository_manual_merge.anvil["ix/homesvc"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/homesvc"]
  to   = forgejo_repository_archive.listed["ix/homesvc"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/homesvc"]
  to   = forgejo_branch_protection.listed["ix/homesvc"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/homesvc"]
  to   = forgejo_branch_protection.bumped["ix/homesvc"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/homesvc"]
  to   = forgejo_collaborator.bump_pusher["ix/homesvc"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/kb"]
  to   = forgejo_repository_topics.listed["ix/kb"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/kb"]
  to   = forgejo_repository_manual_merge.anvil["ix/kb"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/kb"]
  to   = forgejo_repository_archive.listed["ix/kb"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/kb"]
  to   = forgejo_branch_protection.listed["ix/kb"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/kb"]
  to   = forgejo_branch_protection.bumped["ix/kb"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/kb"]
  to   = forgejo_collaborator.bump_pusher["ix/kb"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/logline"]
  to   = forgejo_repository_topics.listed["ix/logline"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/logline"]
  to   = forgejo_repository_manual_merge.anvil["ix/logline"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/logline"]
  to   = forgejo_repository_archive.listed["ix/logline"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/logline"]
  to   = forgejo_branch_protection.listed["ix/logline"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/logline"]
  to   = forgejo_branch_protection.bumped["ix/logline"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/logline"]
  to   = forgejo_collaborator.bump_pusher["ix/logline"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/menu-save"]
  to   = forgejo_repository_topics.listed["ix/menu-save"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/menu-save"]
  to   = forgejo_repository_manual_merge.anvil["ix/menu-save"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/menu-save"]
  to   = forgejo_repository_archive.listed["ix/menu-save"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/menu-save"]
  to   = forgejo_branch_protection.listed["ix/menu-save"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/menu-save"]
  to   = forgejo_branch_protection.bumped["ix/menu-save"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/menu-save"]
  to   = forgejo_collaborator.bump_pusher["ix/menu-save"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/nas"]
  to   = forgejo_repository_topics.listed["ix/nas"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/nas"]
  to   = forgejo_repository_manual_merge.anvil["ix/nas"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/nas"]
  to   = forgejo_repository_archive.listed["ix/nas"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/nas"]
  to   = forgejo_branch_protection.listed["ix/nas"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/nas"]
  to   = forgejo_branch_protection.bumped["ix/nas"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/nas"]
  to   = forgejo_collaborator.bump_pusher["ix/nas"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/nas-admin"]
  to   = forgejo_repository_topics.listed["ix/nas-admin"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/nas-admin"]
  to   = forgejo_repository_manual_merge.anvil["ix/nas-admin"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/nas-admin"]
  to   = forgejo_repository_archive.listed["ix/nas-admin"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/nas-admin"]
  to   = forgejo_branch_protection.listed["ix/nas-admin"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/nas-admin"]
  to   = forgejo_branch_protection.bumped["ix/nas-admin"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/nas-admin"]
  to   = forgejo_collaborator.bump_pusher["ix/nas-admin"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/netclient"]
  to   = forgejo_repository_topics.listed["ix/netclient"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/netclient"]
  to   = forgejo_repository_manual_merge.anvil["ix/netclient"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/netclient"]
  to   = forgejo_repository_archive.listed["ix/netclient"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/netclient"]
  to   = forgejo_branch_protection.listed["ix/netclient"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/netclient"]
  to   = forgejo_branch_protection.bumped["ix/netclient"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/netclient"]
  to   = forgejo_collaborator.bump_pusher["ix/netclient"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/netfs"]
  to   = forgejo_repository_topics.listed["ix/netfs"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/netfs"]
  to   = forgejo_repository_manual_merge.anvil["ix/netfs"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/netfs"]
  to   = forgejo_repository_archive.listed["ix/netfs"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/netfs"]
  to   = forgejo_branch_protection.listed["ix/netfs"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/netfs"]
  to   = forgejo_branch_protection.bumped["ix/netfs"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/netfs"]
  to   = forgejo_collaborator.bump_pusher["ix/netfs"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/one-copy"]
  to   = forgejo_repository_topics.listed["ix/one-copy"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/one-copy"]
  to   = forgejo_repository_manual_merge.anvil["ix/one-copy"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/one-copy"]
  to   = forgejo_repository_archive.listed["ix/one-copy"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/one-copy"]
  to   = forgejo_branch_protection.bumped["ix/one-copy"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/one-copy"]
  to   = forgejo_collaborator.bump_pusher["ix/one-copy"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/ozzy-mari-extravaganza"]
  to   = forgejo_repository_topics.listed["ix/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/ozzy-mari-extravaganza"]
  to   = forgejo_repository_manual_merge.anvil["ix/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/ozzy-mari-extravaganza"]
  to   = forgejo_repository_archive.listed["ix/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/ozzy-mari-extravaganza"]
  to   = forgejo_branch_protection.listed["ix/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/ozzy-mari-extravaganza"]
  to   = forgejo_branch_protection.bumped["ix/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/ozzy-mari-extravaganza"]
  to   = forgejo_collaborator.bump_pusher["ix/ozzy-mari-extravaganza"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/phone"]
  to   = forgejo_repository_topics.listed["ix/phone"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/phone"]
  to   = forgejo_repository_manual_merge.anvil["ix/phone"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/phone"]
  to   = forgejo_repository_archive.listed["ix/phone"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/phone"]
  to   = forgejo_branch_protection.listed["ix/phone"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/phone"]
  to   = forgejo_branch_protection.bumped["ix/phone"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/phone"]
  to   = forgejo_collaborator.bump_pusher["ix/phone"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/pr"]
  to   = forgejo_repository_topics.listed["ix/pr"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/pr"]
  to   = forgejo_repository_manual_merge.anvil["ix/pr"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/pr"]
  to   = forgejo_repository_archive.listed["ix/pr"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/pr"]
  to   = forgejo_branch_protection.bumped["ix/pr"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/pr"]
  to   = forgejo_collaborator.bump_pusher["ix/pr"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/pull-request"]
  to   = forgejo_repository_topics.listed["ix/pull-request"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/pull-request"]
  to   = forgejo_repository_manual_merge.anvil["ix/pull-request"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/pull-request"]
  to   = forgejo_repository_archive.listed["ix/pull-request"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/pull-request"]
  to   = forgejo_branch_protection.listed["ix/pull-request"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/pull-request"]
  to   = forgejo_branch_protection.bumped["ix/pull-request"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/pull-request"]
  to   = forgejo_collaborator.bump_pusher["ix/pull-request"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/recorder"]
  to   = forgejo_repository_topics.listed["ix/recorder"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/recorder"]
  to   = forgejo_repository_manual_merge.anvil["ix/recorder"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/recorder"]
  to   = forgejo_repository_archive.listed["ix/recorder"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/recorder"]
  to   = forgejo_branch_protection.listed["ix/recorder"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/recorder"]
  to   = forgejo_branch_protection.bumped["ix/recorder"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/recorder"]
  to   = forgejo_collaborator.bump_pusher["ix/recorder"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/repo-read"]
  to   = forgejo_repository_topics.listed["ix/repo-read"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/repo-read"]
  to   = forgejo_repository_manual_merge.anvil["ix/repo-read"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/repo-read"]
  to   = forgejo_repository_archive.listed["ix/repo-read"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/repo-read"]
  to   = forgejo_branch_protection.listed["ix/repo-read"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/repo-read"]
  to   = forgejo_branch_protection.bumped["ix/repo-read"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/repo-read"]
  to   = forgejo_collaborator.bump_pusher["ix/repo-read"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/router"]
  to   = forgejo_repository_topics.listed["ix/router"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/router"]
  to   = forgejo_repository_manual_merge.anvil["ix/router"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/router"]
  to   = forgejo_repository_archive.listed["ix/router"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/router"]
  to   = forgejo_branch_protection.listed["ix/router"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/router"]
  to   = forgejo_branch_protection.bumped["ix/router"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/router"]
  to   = forgejo_collaborator.bump_pusher["ix/router"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/routerfw"]
  to   = forgejo_repository_topics.listed["ix/routerfw"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/routerfw"]
  to   = forgejo_repository_manual_merge.anvil["ix/routerfw"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/routerfw"]
  to   = forgejo_repository_archive.listed["ix/routerfw"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/routerfw"]
  to   = forgejo_branch_protection.bumped["ix/routerfw"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/routerfw"]
  to   = forgejo_collaborator.bump_pusher["ix/routerfw"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/search"]
  to   = forgejo_repository_topics.listed["ix/search"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/search"]
  to   = forgejo_repository_manual_merge.anvil["ix/search"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/search"]
  to   = forgejo_repository_archive.listed["ix/search"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/search"]
  to   = forgejo_branch_protection.listed["ix/search"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/search"]
  to   = forgejo_branch_protection.bumped["ix/search"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/search"]
  to   = forgejo_collaborator.bump_pusher["ix/search"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/sessionnote"]
  to   = forgejo_repository_topics.listed["ix/sessionnote"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/sessionnote"]
  to   = forgejo_repository_manual_merge.anvil["ix/sessionnote"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/sessionnote"]
  to   = forgejo_repository_archive.listed["ix/sessionnote"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/sessionnote"]
  to   = forgejo_branch_protection.listed["ix/sessionnote"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/sessionnote"]
  to   = forgejo_branch_protection.bumped["ix/sessionnote"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/sessionnote"]
  to   = forgejo_collaborator.bump_pusher["ix/sessionnote"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/site-login"]
  to   = forgejo_repository_topics.listed["ix/site-login"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/site-login"]
  to   = forgejo_repository_manual_merge.anvil["ix/site-login"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/site-login"]
  to   = forgejo_repository_archive.listed["ix/site-login"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/site-login"]
  to   = forgejo_branch_protection.listed["ix/site-login"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/site-login"]
  to   = forgejo_branch_protection.bumped["ix/site-login"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/site-login"]
  to   = forgejo_collaborator.bump_pusher["ix/site-login"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/spawn"]
  to   = forgejo_repository_topics.listed["ix/spawn"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/spawn"]
  to   = forgejo_repository_manual_merge.anvil["ix/spawn"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/spawn"]
  to   = forgejo_repository_archive.listed["ix/spawn"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/spawn"]
  to   = forgejo_branch_protection.bumped["ix/spawn"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/spawn"]
  to   = forgejo_collaborator.bump_pusher["ix/spawn"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/strip-owner"]
  to   = forgejo_repository_topics.listed["ix/strip-owner"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/strip-owner"]
  to   = forgejo_repository_manual_merge.anvil["ix/strip-owner"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/strip-owner"]
  to   = forgejo_repository_archive.listed["ix/strip-owner"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/strip-owner"]
  to   = forgejo_branch_protection.listed["ix/strip-owner"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/strip-owner"]
  to   = forgejo_branch_protection.bumped["ix/strip-owner"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/strip-owner"]
  to   = forgejo_collaborator.bump_pusher["ix/strip-owner"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/strip-protocol"]
  to   = forgejo_repository_topics.listed["ix/strip-protocol"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/strip-protocol"]
  to   = forgejo_repository_manual_merge.anvil["ix/strip-protocol"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/strip-protocol"]
  to   = forgejo_repository_archive.listed["ix/strip-protocol"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/strip-protocol"]
  to   = forgejo_branch_protection.bumped["ix/strip-protocol"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/strip-protocol"]
  to   = forgejo_collaborator.bump_pusher["ix/strip-protocol"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/strip-store"]
  to   = forgejo_repository_topics.listed["ix/strip-store"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/strip-store"]
  to   = forgejo_repository_manual_merge.anvil["ix/strip-store"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/strip-store"]
  to   = forgejo_repository_archive.listed["ix/strip-store"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/strip-store"]
  to   = forgejo_branch_protection.bumped["ix/strip-store"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/strip-store"]
  to   = forgejo_collaborator.bump_pusher["ix/strip-store"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/tcell-types"]
  to   = forgejo_repository_topics.listed["ix/tcell-types"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/tcell-types"]
  to   = forgejo_repository_manual_merge.anvil["ix/tcell-types"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/tcell-types"]
  to   = forgejo_repository_archive.listed["ix/tcell-types"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/tcell-types"]
  to   = forgejo_branch_protection.bumped["ix/tcell-types"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/tcell-types"]
  to   = forgejo_collaborator.bump_pusher["ix/tcell-types"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/term-share"]
  to   = forgejo_repository_topics.listed["ix/term-share"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/term-share"]
  to   = forgejo_repository_manual_merge.anvil["ix/term-share"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/term-share"]
  to   = forgejo_repository_archive.listed["ix/term-share"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/term-share"]
  to   = forgejo_branch_protection.listed["ix/term-share"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/term-share"]
  to   = forgejo_branch_protection.bumped["ix/term-share"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/term-share"]
  to   = forgejo_collaborator.bump_pusher["ix/term-share"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/termconsole"]
  to   = forgejo_repository_topics.listed["ix/termconsole"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/termconsole"]
  to   = forgejo_repository_manual_merge.anvil["ix/termconsole"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/termconsole"]
  to   = forgejo_repository_archive.listed["ix/termconsole"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/termconsole"]
  to   = forgejo_branch_protection.listed["ix/termconsole"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/termconsole"]
  to   = forgejo_branch_protection.bumped["ix/termconsole"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/termconsole"]
  to   = forgejo_collaborator.bump_pusher["ix/termconsole"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/preview"]
  to   = forgejo_repository_topics.listed["ix/preview"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/preview"]
  to   = forgejo_repository_manual_merge.anvil["ix/preview"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/preview"]
  to   = forgejo_repository_archive.listed["ix/preview"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/preview"]
  to   = forgejo_branch_protection.listed["ix/preview"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/preview"]
  to   = forgejo_branch_protection.bumped["ix/preview"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/preview"]
  to   = forgejo_collaborator.bump_pusher["ix/preview"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/strip"]
  to   = forgejo_repository_topics.listed["ix/strip"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/strip"]
  to   = forgejo_repository_manual_merge.anvil["ix/strip"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/strip"]
  to   = forgejo_repository_archive.listed["ix/strip"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/strip"]
  to   = forgejo_branch_protection.listed["ix/strip"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/strip"]
  to   = forgejo_branch_protection.bumped["ix/strip"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/strip"]
  to   = forgejo_collaborator.bump_pusher["ix/strip"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/replicant"]
  to   = forgejo_repository_topics.listed["ix/replicant"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/replicant"]
  to   = forgejo_repository_manual_merge.anvil["ix/replicant"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/replicant"]
  to   = forgejo_repository_archive.listed["ix/replicant"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/replicant"]
  to   = forgejo_branch_protection.listed["ix/replicant"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/replicant"]
  to   = forgejo_branch_protection.bumped["ix/replicant"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/replicant"]
  to   = forgejo_collaborator.bump_pusher["ix/replicant"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/transcript"]
  to   = forgejo_repository_topics.listed["ix/transcript"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/transcript"]
  to   = forgejo_repository_manual_merge.anvil["ix/transcript"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/transcript"]
  to   = forgejo_repository_archive.listed["ix/transcript"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/transcript"]
  to   = forgejo_branch_protection.bumped["ix/transcript"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/transcript"]
  to   = forgejo_collaborator.bump_pusher["ix/transcript"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/tuimail"]
  to   = forgejo_repository_topics.listed["ix/tuimail"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/tuimail"]
  to   = forgejo_repository_manual_merge.anvil["ix/tuimail"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/tuimail"]
  to   = forgejo_repository_archive.listed["ix/tuimail"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/tuimail"]
  to   = forgejo_branch_protection.listed["ix/tuimail"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/tuimail"]
  to   = forgejo_branch_protection.bumped["ix/tuimail"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/tuimail"]
  to   = forgejo_collaborator.bump_pusher["ix/tuimail"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/uniseg"]
  to   = forgejo_repository_topics.listed["ix/uniseg"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/uniseg"]
  to   = forgejo_repository_manual_merge.anvil["ix/uniseg"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/uniseg"]
  to   = forgejo_repository_archive.listed["ix/uniseg"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/uniseg"]
  to   = forgejo_branch_protection.bumped["ix/uniseg"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/uniseg"]
  to   = forgejo_collaborator.bump_pusher["ix/uniseg"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/where-nelson"]
  to   = forgejo_repository_topics.listed["ix/where-nelson"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/where-nelson"]
  to   = forgejo_repository_manual_merge.anvil["ix/where-nelson"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/where-nelson"]
  to   = forgejo_repository_archive.listed["ix/where-nelson"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/where-nelson"]
  to   = forgejo_branch_protection.listed["ix/where-nelson"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/where-nelson"]
  to   = forgejo_branch_protection.bumped["ix/where-nelson"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/where-nelson"]
  to   = forgejo_collaborator.bump_pusher["ix/where-nelson"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/window-shot"]
  to   = forgejo_repository_topics.listed["ix/window-shot"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/window-shot"]
  to   = forgejo_repository_manual_merge.anvil["ix/window-shot"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/window-shot"]
  to   = forgejo_repository_archive.listed["ix/window-shot"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/window-shot"]
  to   = forgejo_branch_protection.listed["ix/window-shot"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/window-shot"]
  to   = forgejo_branch_protection.bumped["ix/window-shot"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/window-shot"]
  to   = forgejo_collaborator.bump_pusher["ix/window-shot"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/work-item-management"]
  to   = forgejo_repository_topics.listed["ix/work-item-management"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/work-item-management"]
  to   = forgejo_repository_manual_merge.anvil["ix/work-item-management"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/work-item-management"]
  to   = forgejo_repository_archive.listed["ix/work-item-management"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/work-item-management"]
  to   = forgejo_branch_protection.listed["ix/work-item-management"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/work-item-management"]
  to   = forgejo_branch_protection.bumped["ix/work-item-management"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/work-item-management"]
  to   = forgejo_collaborator.bump_pusher["ix/work-item-management"]
}

moved {
  from = forgejo_repository_topics.listed["ordos/worktree"]
  to   = forgejo_repository_topics.listed["ix/worktree"]
}

moved {
  from = forgejo_repository_manual_merge.anvil["ordos/worktree"]
  to   = forgejo_repository_manual_merge.anvil["ix/worktree"]
}

moved {
  from = forgejo_repository_archive.listed["ordos/worktree"]
  to   = forgejo_repository_archive.listed["ix/worktree"]
}

moved {
  from = forgejo_branch_protection.listed["ordos/worktree"]
  to   = forgejo_branch_protection.listed["ix/worktree"]
}

moved {
  from = forgejo_branch_protection.bumped["ordos/worktree"]
  to   = forgejo_branch_protection.bumped["ix/worktree"]
}

moved {
  from = forgejo_collaborator.bump_pusher["ordos/worktree"]
  to   = forgejo_collaborator.bump_pusher["ix/worktree"]
}
