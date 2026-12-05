# 20 OSINT Username Investigation Tools — Research Reference

> A searchable index of all 20 entries from the user-shared HexSec infographic **“Top OSINT Tools — Username Investigation Tools”**, with the original numbering retained. This page is a **study bookmark list**, not an endorsement or record of investigations performed.

**Attribution:** HexSec, as credited in the graphic. **Recorded:** December 5, 2026. Some entries are software tools, some are website aggregators, and some are general platform search functions; they should not all be treated as equivalent username investigators.

[Central learning resource hub](cloud-learning-games.md) · [Cybersecurity websites directory](cybersecurity-websites-20.md) · [Blue Team / SOC learning plan](../security/blue-team-learning-plan.md) · [Project-Lab README](../../README.md)

## All 20 entries from the infographic

| Image # | OSINT resource | Intended purpose / learning use | Type | Availability / accuracy note |
|---:|---|---|---|---|
| 1 | [Sherlock](https://github.com/sherlock-project/sherlock) | Search for username matches across many public websites | Open-source CLI | Project repository available |
| 2 | [Maigret](https://github.com/soxoj/maigret) | Check public profile presence and related username signals across supported services | Open-source CLI | Project repository available |
| 3 | [WhatsMyName](https://github.com/WebBreacher/WhatsMyName) | Consult the original username site dataset and legacy checking approaches | Dataset / historical reference | Archived November 9, 2026; no longer maintained |
| 4 | [Namechk](https://namechk.com/) | Check social handle and domain-name availability | Web-based availability checker | Use current features; existence is not identity |
| 5 | [KnowEm](https://knowem.com/) | Historical username/brand availability checking across social networks | Legacy web service | Reported unavailable in late 2026; retained as historical resource |
| 6 | [Blackbird](https://github.com/antoniaci/blackbird) | Open-source searches for public social profiles based on user-provided handles | Open-source CLI | Former p1ngul1n0 repository redirects to antoniaci |
| 7 | [Snoop](https://github.com/snooppr/snoop) | Check public username availability/presence across supported websites | Open-source CLI | Project repository available; review setup and license |
| 8 | [Namecheckr](https://namecheckr.com/) | Historical name/domain availability checking service | Legacy web service | Checker reported unavailable in 2026; verify before use |
| 9 | [Instant Username](https://instantusername.com/) | Quickly check username availability on supported platforms | Web-based availability checker | Site page accessible December 2026 |
| 10 | [UserSearch](https://usersearch.org/) | Look up public account-name traces across supported sites | Web-based aggregator | Site page accessible; verify results independently |
| 11 | [Social Searcher](https://www.social-searcher.com/) | Search public mentions, posts, profiles and keywords | Social/public web search | Site page accessible; coverage depends on indexing |
| 12 | [GitHub Search](https://github.com/search) | Search public GitHub users and repositories | Platform search | Search scope and filters may vary |
| 13 | [GitLab Search](https://gitlab.com/search) | Search public GitLab users and projects | Platform search | Search scope and filters may vary |
| 14 | [Reddit Search](https://www.reddit.com/search/) | Find public Reddit posts and user-related discussions | Platform search | Do not assume matching handles are the same person |
| 15 | [Keybase](https://keybase.io/) | View published account proofs and voluntarily linked public identities | Public profile/proof platform | Treat cryptographic proofs separately from casual handle matches |
| 16 | [Disqus](https://disqus.com/) | Review accessible public commenting profiles and discussions | Public commenting platform | Search features may change; login may be required |
| 17 | [Steam Community Search](https://steamcommunity.com/search/users/) | Search public Steam community names and profiles | Gaming platform search | Display names are non-unique; privacy settings limit visibility |
| 18 | [About.me](https://about.me/) | Find publicly published personal/creator bio pages | Public profile directory | Profile content may be self-declared and outdated |
| 19 | [Flickr Search](https://www.flickr.com/search/people/) | Search publicly indexed photographer/user profiles | Photo-sharing platform | Follow licensing and image privacy expectations |
| 20 | [Medium Search](https://medium.com/search) | Locate public author profiles, posts and handles | Publishing platform search | Name matches do not establish identity |

## Important status checks

- **WhatsMyName:** The original [WebBreacher/WhatsMyName](https://github.com/WebBreacher/WhatsMyName) repository states it closed on **November 9, 2026**, and its data is no longer maintained. Keep it as a historical reference rather than assuming that an external website with a similar name represents the same project.
- **KnowEm:** Reports from late 2026 indicated that the original website was unavailable. Its historical [KnowEm API repository](https://github.com/KnowEm/knowemapi) remains a reference; the linked service may not work.
- **Namecheckr:** Its former online checker was also reported unavailable in 2026. The original URL is retained for completeness, **not** represented as operational.
- **Blackbird:** The older GitHub project URL under `p1ngul1n0` currently redirects to `antoniaci/blackbird`.
- All other links are starting points, not a guarantee that every feature, account, plan or search is working. Check current terms of service and the latest project documentation.

## Choose the right kind of resource

| Goal | Better starting points | Interpretation |
|---|---|---|
| Audit **your own** username footprint | Sherlock, Maigret, Blackbird, Snoop | Cross-platform candidate matches require manual validation; automated hits can be false positives |
| Check whether a new alias is available | Namechk, Instant Username | A taken/free status does **not** prove a specific person owns it |
| Examine public developer activity | GitHub Search, GitLab Search | Read publicly shared repositories and profile claims; avoid inferring personal identity from a handle alone |
| Review public content on social/media platforms | Reddit, Steam, Medium, Flickr, Disqus | Respect profile visibility and platform restrictions |
| Explore voluntarily linked identities | Keybase, About.me | Confirm whether claims are signed, self-declared or independently verified |

## Suggested safe portfolio exercise

Create a **self-audit of your own accounts or fictional test handles**, without collecting a third party's personal information:

1. Pick a username you control or a clearly fictional training handle.
2. Check it with one username availability tool, and note whether the result is “available,” “present,” “uncertain,” or “not tested.”
3. Verify any result by opening the public profile directly, without logging in as someone else or circumventing access controls.
4. Record **which site was checked, the query format, timestamp, observed evidence, false positives and limitations**, while avoiding private identifiers in this public repository.
5. Summarize how account reuse can increase the discoverability of a digital footprint and recommend defensive privacy practices.

## Ethical boundaries

Only use this index for lawful, authorized OSINT, self-assessment, public research and approved security investigations. Do not use it for harassment, stalking, doxxing, impersonation, credential attacks, bulk scraping that violates a site's terms, or attempts to uncover hidden/private accounts. A matching username is **not sufficient evidence of identity**. Never publish usernames that may expose private people in lab reports.

**Source note:** Descriptions reflect the shared graphic with additional context for availability and safe use; the original illustration itself is not included in this Markdown page.
