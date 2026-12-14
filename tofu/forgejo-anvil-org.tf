# The CICD monobinary moved into its own org, anvil (Nelson, 2026-12-14, ORD-1210; kb
# nelson-2026-12-14-house-program-spread-across): romaine-life/house-program became the root
# anvil/anvil, romaine-life/ammon became anvil/ammon, and romaine-life/anvil (the build queue)
# became anvil/queue. A rename keeps the repository's ID, so its topics, protection and
# visibility are the same objects under the new key (as forgejo-anvil-rename.tf's were); Forgejo
# redirects the old names. anvil/converge is new.
#
# All four are members of anvil/anvil's world, which the house queue on upstairspc lands as
# merge-queue (ORD-1122, kb anvil-one-owner-per-main): world = true gives each the manual-merge
# setting the queue marks its pull requests merged with (set by hand on 2026-12-14 until this
# applies), and moves a protected one from listed to bumped: merge-queue alone pushes and merges,
# as the hub set by hand on anvil/anvil and anvil/queue.

moved {
  from = forgejo_repository_topics.listed["romaine-life/house-program"]
  to   = forgejo_repository_topics.listed["anvil/anvil"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/house-program"]
  to   = forgejo_branch_protection.bumped["anvil/anvil"]
}

moved {
  from = forgejo_repository_visibility.public["romaine-life/house-program"]
  to   = forgejo_repository_visibility.public["anvil/anvil"]
}

moved {
  from = forgejo_repository_topics.listed["romaine-life/ammon"]
  to   = forgejo_repository_topics.listed["anvil/ammon"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/ammon"]
  to   = forgejo_branch_protection.bumped["anvil/ammon"]
}

moved {
  from = forgejo_repository_visibility.public["romaine-life/ammon"]
  to   = forgejo_repository_visibility.public["anvil/ammon"]
}

# romaine-life/anvil's protection went back from bumped to listed when it left the Go suite
# (forgejo-repositories.tf); as a world member it is bumped again.
moved {
  from = forgejo_repository_topics.listed["romaine-life/anvil"]
  to   = forgejo_repository_topics.listed["anvil/queue"]
}

moved {
  from = forgejo_branch_protection.listed["romaine-life/anvil"]
  to   = forgejo_branch_protection.bumped["anvil/queue"]
}
