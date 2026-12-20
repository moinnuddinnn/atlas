# ATLAS security policy

## Reporting a suspected vulnerability

Open the [Security tab](https://github.com/moinnuddinnn/atlas/security).
If **Report a vulnerability** appears, use that private form. Check that
the destination is moinnuddinnn/atlas before submitting.

If the button is absent, [open an issue](https://github.com/moinnuddinnn/atlas/issues/new)
with only this request:

> @moinnuddinnn, please provide a private security reporting channel.

The issue is public. Leave technical details out of the title, body and
attachments. Wait for the repository owner to confirm a private channel.
Do not post a public fix, reproducer, logs or Jira ticket about the finding.

In private, include the affected tag or commit, component, environment,
observed behavior, expected behavior and likely impact. Provide minimal
reproduction steps using synthetic data in an isolated environment.
Remove credentials, identifiers, customer data and raw telemetry.
If a credential was exposed, revoke or rotate it immediately.

## Supported versions

ATLAS is experimental. During the 0.x series, maintainers investigate
reports against main and the latest published tag. Fixes land on main
and ship in a subsequent release. Older tags have no backport commitment.
Include your exact revision even if you cannot test the latest version.

## Maintainer response

1. Acknowledge privately, record affected revisions and restrict access
   to the report. Keep sensitive details out of public automation logs.
2. Assess impact, exposure and required privileges. Prioritize ongoing
   exposure and contain it before routine remediation.
3. Reproduce in an isolated lab. Prepare the fix privately with a regression
   test. Run make check, make hooks and make audit in a trusted environment.
4. Verify the corrected behavior, coordinate disclosure with the reporter
   and publish affected versions, mitigation and upgrade instructions
   when the fix is available. Ask before crediting the reporter.
5. Confirm containment and record follow-up work without sensitive data.
