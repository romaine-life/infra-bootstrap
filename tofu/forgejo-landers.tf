# The team landers in each Forgejo organization the repository list covers (ix, romaine-life,
# nelsong6; ordos, empty since ORD-62, is left out): who may push to and merge into their
# protected default branches beside merge-queue. Made by hand on 2026-12-06 (team ids: ix 16, ordos 15, romaine-life 17, nelsong6 18):
# write on every repository, code and pull requests only, with nelson and merge-queue as
# members. The teams themselves aren't managed here: reading a team needs read:organization,
# which CI's job token doesn't carry, so managing them failed every plan ("Unable to list
# teams", IB-19). Its place in each rule's whitelists is forgejo_branch_protection.bumped's
# (forgejo-repositories.tf); a listed rule's whitelists are left as each repository has them,
# so the hand-made entry there stays. An archived repository's rule is frozen (Forgejo refuses
# a change with 423; romaine-life/preview and strip refused landers by hand), so it is left
# without the team.

locals {
  forgejo_landers_orgs = toset(["ix", "romaine-life", "nelsong6"])
  forgejo_landers_team = "landers"
  forgejo_landers_rules = toset([
    for name, suites in local.forgejo_bumped : name
    if contains(local.forgejo_landers_orgs, split("/", name)[0]) && !try(local.forgejo_repositories[name].archived, false)
  ])
}
