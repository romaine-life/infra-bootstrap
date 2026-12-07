# romaine-life/merge-queue was renamed romaine-life/anvil (MQ-41). A rename keeps the
# repository's ID, so its protection and anvil's push right are the same objects under the new
# key; the topics name the repository by owner and name, and the provider plans their move as
# an update through the rename's redirect (as forgejo-ordos-moves.tf's transfers do).

moved {
  from = forgejo_repository_topics.listed["romaine-life/merge-queue"]
  to   = forgejo_repository_topics.listed["romaine-life/anvil"]
}

moved {
  from = forgejo_branch_protection.bumped["romaine-life/merge-queue"]
  to   = forgejo_branch_protection.bumped["romaine-life/anvil"]
}

moved {
  from = forgejo_collaborator.bump_pusher["romaine-life/merge-queue"]
  to   = forgejo_collaborator.bump_pusher["romaine-life/anvil"]
}
