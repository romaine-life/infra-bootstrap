# ============================================================================
# source's tokens through Azure federation: the test (ORD-1173)
# ============================================================================
# ix/source signs tokens as https://ix.romaine.life/source, publishing its keys
# at /.well-known/jwks.json there. A release's token names the subject
# repo:<owner>/<repo>:release and the audience api://AzureADTokenExchange (the
# designer's ruling on ORD-1173: one identity per app, one credential for its
# repo's release; Entra matches the subject exactly, with no wildcards).
#
# This identity proves Entra takes such a token: source signs one for
# test/push-check (asked by anvil, MQ-71), and its exchange at
# login.microsoftonline.com for this identity's client id must succeed. It holds
# no role, so a token for it reaches nothing. Removed once the exchange passes.
# ============================================================================

resource "azurerm_user_assigned_identity" "source_federation_test" {
  name                = "source-federation-test"
  resource_group_name = data.azurerm_resource_group.main.name
  location            = data.azurerm_resource_group.main.location
}

resource "azurerm_federated_identity_credential" "source_federation_test" {
  name                = "source-test-push-check-release"
  resource_group_name = data.azurerm_resource_group.main.name
  parent_id           = azurerm_user_assigned_identity.source_federation_test.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = "https://ix.romaine.life/source"
  subject             = "repo:test/push-check:release"
}

# The client id the exchange names; not a secret.
output "source_federation_test_client_id" {
  value       = azurerm_user_assigned_identity.source_federation_test.client_id
  description = "source-federation-test's client id, for ORD-1173's token exchange"
}
