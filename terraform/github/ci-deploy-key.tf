# CI in learnings pushes image tags to learnings-deploy: the public half goes to
# learnings-deploy as a deploy key, the private half to learnings as an Actions secret.
resource "tls_private_key" "deploy" {
  algorithm = "ED25519"
}

resource "github_repository_deploy_key" "ci" {
  repository = github_repository.learnings_deploy.name
  title      = "ci"
  key        = tls_private_key.deploy.public_key_openssh
  read_only  = false
}

resource "github_actions_secret" "deploy_key" {
  repository  = github_repository.learnings.name
  secret_name = "DEPLOY_KEY"
  value       = tls_private_key.deploy.private_key_openssh
}
