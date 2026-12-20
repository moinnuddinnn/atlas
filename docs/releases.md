# Release rehearsal and rollback

Use a full clone with tags, activated development environment and Gitleaks
installed as described in CONTRIBUTING.md. VERSION is a candidate until
publication. Use stable MAJOR.MINOR.PATCH numbers without leading zeros.
Update the first numbered CHANGELOG.md heading in the same PR.

Run make release-dry-run on a clean commit. It runs quality, hook, history
and dependency checks, then archives tracked files and generates release
notes from commit subjects since the previous reachable version tag.
Run (cd dist && sha256sum -c SHA256SUMS). Review the archive contents and
RELEASE.md for sensitive data and accuracy. Checksums detect corruption,
but do not authenticate the publisher.

## Publication after review

1. Confirm both CI versions pass on main. Finalize the changelog heading
   and merge it before tagging. Check the exact commit again.
2. In GitHub Actions choose Release on main, enter the expected tag
   (for example v0.0.2) and leave publish unchecked. Inspect the resulting
   release-candidate artifact. Keep the tag unset until approval.
3. After approval, on synchronized main use git tag -a v0.0.2 -m "Foundation Hardening"
   and git push origin refs/tags/v0.0.2, substituting the reviewed version.
4. Run Release on the same main commit and tag with publish enabled.
   Verify the published files against SHA256SUMS. If a partial release
   exists, inspect it before retrying. Never move a published tag.

## Rollback rehearsal

Run git worktree add --detach ../atlas-rollback v0.0.1 for this candidate.
In that directory use a separate virtual environment, install that tag's
requirements-dev.txt and run make test demo. Verify the 2.00x example.
For later releases choose the previous verified tag and its documented tests.
A worktree only tests the fallback. To recover a deployment, restore the
verified prior artifact, check health and error rates, record both revisions
and prepare a corrective patch release.
