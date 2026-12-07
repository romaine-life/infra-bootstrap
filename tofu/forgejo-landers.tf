# The team landers in the Forgejo organizations ix and ordos: who may push to and merge into
# their protected default branches beside merge-queue. Made by hand on 2026-12-06 and adopted
# here, so the next apply keeps it: write on every repository, code and pull requests only,
# with nelson and merge-queue as members. Its place in each rule's whitelists is
# forgejo_branch_protection.bumped's (forgejo-repositories.tf); a listed rule's whitelists are
# left as each repository has them, so the hand-made entry there stays.

locals {
  forgejo_landers_orgs    = toset(["ix", "ordos"])
  forgejo_landers_members = toset(["nelson", "merge-queue"])
  forgejo_landers_team    = "landers"
}

resource "forgejo_team" "landers" {
  for_each                  = local.forgejo_landers_orgs
  organization              = each.key
  name                      = local.forgejo_landers_team
  permission                = "write"
  includes_all_repositories = true
  units_map = {
    "repo.code"  = "write"
    "repo.pulls" = "write"
  }
}

# ix's team is 16 and ordos's 15; the provider imports a team by <org>/<team>.
import {
  for_each = local.forgejo_landers_orgs
  to       = forgejo_team.landers[each.key]
  id       = "${each.key}/landers"
}

# The provider has no import for a membership, but its create is Forgejo's add-member call,
# which succeeds for a user already in the team, so the first apply adopts each one as it is.
resource "forgejo_team_member" "landers" {
  for_each = { for pair in setproduct(local.forgejo_landers_orgs, local.forgejo_landers_members) : "${pair[0]}/${pair[1]}" => { org = pair[0], user = pair[1] } }
  team_id  = forgejo_team.landers[each.value.org].id
  user     = each.value.user
}
