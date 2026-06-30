# Fusion Sources

This skill was distilled from **private pilot workflows** and **SkillsMP marketplace research** (2026-06-30). Items marked *read* were fetched into context; *search-only* came from SkillsMP keyword search metadata when GitHub fetch timed out.

## Primary (local, fully integrated)

| Source | What was absorbed |
|---|---|
| Private pilot skill draft | Chinese workflow: proactive mentor-table fetch, parallel sub-agent template, report skeleton, rating rubric, Excel/conda conventions |
| Private agent conversations | User intent: repeat prior report format for a new school; **forbid** `待确认/空白/信息不足` in final output; fill real evaluation links |
| Private matching reports (2 schools) | Screening exclusions, section depth, accounting/finance + internship + low-pressure constraints |
| `skill-creator` (Anthropic-style) | Frontmatter, progressive disclosure, bundled references, evals layout |

No student names, school names, mentor names, or local filesystem paths from those pilots are included in this public skill.

## SkillsMP marketplace (*search* / *read*)

| Skill | Author | Stars | Integration |
|---|---|---:|---|
| [academic-mentor](https://skillsmp.com/creators/zhenrobotics/openclaw-academic-mentor/skill) | ZhenRobotics | 0 | *read* — ranked advisor matches, contact strategy, application difficulty tiers; **not** copied Python API |
| [paper-mentor](https://skillsmp.com/creators/denniswei9898/paper-mentor/skills-paper-mentor) | DennisWei9898 | 26 | *read* — never invent literature; honest uncertainty; **boundary** (thesis coach ≠ advisor picker) |
| [advisor-profile-maintainer](https://skillsmp.com/creators/pzq-ship-it/codex-research-workflow-html/skills-advisor-profile-maintainer) | PZQ-ship-it | 0 | *search-only* — private long-lived advisor profile; **boundary** in description |
| [advisor-update-writer](https://skillsmp.com/creators/neversight/learn-skills.dev/data-skills-md-a-green-hand-jack-ml-research-skills-advisor-update-writer) | NeverSight | 173 | *search-only* — progress emails; **boundary** in description |
| [create-mentor](https://skillsmp.com/creators/wkk13/mentor-skill/skill) | Wkk13 | 4 | *search-only* — distill *one* advisor from private chat; opposite scope |
| [dr-tang-advisor-review](https://skillsmp.com/creators/137985990/dr.tang-skill/skill) | 137985990 | 0 | *search-only* — pre-send draft review; **boundary** |

## Explicitly not merged

- **paper-mentor** Socratic phases / department profiles — different job (writing coach).
- **academic-mentor** automated scoring engine — no bundled Python package; kept narrative patterns only.
- Executive/C-level "mentor" skills from SkillsMP — irrelevant keyword collisions.

## SkillsMP tool notes

- `skillsmp_search_skills` succeeded for English queries (`advisor mentor professor matching graduate`).
- `skillsmp_ai_search_skills` returned HTTP 404 on `/api/v1/skills/ai-search` (MCP lite endpoint gap).
- `skillsmp_read_skill` failed with GitHub fetch errors in-session; `academic-mentor` and `paper-mentor` SKILL.md were retrieved via raw GitHub URLs instead.
