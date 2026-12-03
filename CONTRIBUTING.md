# Contributing to Alpine

These guidelines apply to contributions to Alpine projects, including code,
patches, bug reports, documentation, and review discussions. Follow the project's
specific guidelines as well. For help getting started, see the
[contributor guide](https://wiki.alpinelinux.org/wiki/Alpine_Linux:Contribute).

Alpine is maintained by volunteers. Please respect maintainers' time by submitting
small, well-thought-out changes.

We expect contributors to do their best, understand what they are submitting, and
think for themselves, regardless of the tools they use.

For contributions using AI assistance, see the [AI policy](AI-policy.md).

## Responsibility and review

You are responsible for the work you submit. Ensure that it complies with
applicable copyright and licensing requirements.

Do not submit work you do not understand. You don't need to know every detail of
unfamiliar code, but tell us what you are unsure about.

Be prepared to explain the change and your reasoning, describe what you tested,
and answer review questions. Explain your assumptions and anything you could not
verify. Your replies must reflect your own understanding and judgment.

If you submit incomplete or insufficiently reviewed work to ask for help, clearly
say so and explain what remains to be done.

## Work from external sources

Document where content taken from upstream projects or other external sources
comes from, and keep the original authorship and required notices. You don't
need to understand every detail of the upstream code, but you are still
responsible for checking that it belongs in Alpine and testing how it works
there.

## Maintainer discretion

Maintainers may decline any contribution. They don't have to review it in detail
first, especially if it ignores these guidelines or would take too much effort to
review or maintain. Maintainers don't have to finish work you left undone. They
may decline a change if they can't tell whether it is correct or right for
Alpine, even if you explained what you didn't check.

## aports-specific guidelines

- The commit author, and anyone named in a trailer with an email address, must be
  a real person.
- Record the original source of an externally sourced patch in a `Patch-Source:`
  field at the beginning of the patch.
- Follow the [APKBUILD coding style](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/CODINGSTYLE.md)
  and [commit message style](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/COMMITSTYLE.md).
