# Repositories on their way to deletion on GitHub. A repository is imported here, then
# removed in the next change, so that change's apply deletes it with the infra-bootstrap
# GitHub App: the same path that deleted diagrams and fzt-showcase (ROMAINE-55). No home
# PC holds an identity that may delete a GitHub repository (AHT-251).
#
# devctl: Nelson's decision (AHT-246) is to destroy it, not keep it archived. Forgejo's
# copy is already deleted (forgejo-management delete); this is its archived GitHub copy.
# ignore_changes = all, so importing it changes nothing on GitHub before it is deleted.
import {
  to = github_repository.deleting["devctl"]
  id = "devctl"
}

resource "github_repository" "deleting" {
  for_each = toset(["devctl"])

  name     = each.key
  archived = true

  lifecycle {
    ignore_changes = all
  }
}
