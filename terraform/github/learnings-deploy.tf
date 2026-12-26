resource "github_repository" "learnings_deploy" {
  allow_auto_merge            = false
  allow_merge_commit          = false
  allow_rebase_merge          = false
  allow_squash_merge          = true
  allow_update_branch         = true
  archive_on_destroy          = true
  delete_branch_on_merge      = true
  description                 = null
  has_discussions             = false
  has_issues                  = false
  has_projects                = false
  has_wiki                    = false
  name                        = "learnings-deploy"
  squash_merge_commit_message = "COMMIT_MESSAGES"
  squash_merge_commit_title   = "COMMIT_OR_PR_TITLE"
  topics                      = []
  visibility                  = "public"
  lifecycle {
    prevent_destroy = true
  }
}
