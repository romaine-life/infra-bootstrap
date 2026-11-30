# Repositories on their way to deletion on GitHub. To delete one, add its name to the set
# below with an import block (one change), then take it out again (the next change): that
# apply deletes it with the infra-bootstrap GitHub App, the same path that deleted diagrams
# and fzt-showcase (ROMAINE-55). No home PC holds an identity that may delete a GitHub
# repository, so `forgejo-management delete` refuses a GitHub copy and points here
# (AHT-251; AHT-273 would let it finish from a PC). ignore_changes = all, so an import
# changes nothing on GitHub before the delete.
#
# Deleted this way: devctl (2026-11-29, Nelson's decision in AHT-246).
resource "github_repository" "deleting" {
  for_each = toset([])

  name     = each.key
  archived = true

  lifecycle {
    ignore_changes = all
  }
}
