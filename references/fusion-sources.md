# Fusion Sources

This skill was distilled from **local execution history** and **SkillsMP marketplace research** (2026-06-30). Items marked *read* were fetched into context; *search-only* came from SkillsMP keyword search metadata when GitHub fetch timed out.

## Primary (local, fully integrated)

| Source | What was absorbed |
|---|---|
| `/Users/jaycexu/0oddjob/rjy/.lightest/skills/advisor-matching-survey/SKILL.md` | Original Chinese workflow: 第〇步抓表、并行子 Agent 模板、国科大/北航报告结构、推荐指数 rubric、Excel/conda 路径 |
| Lightest conversations (`a04d91c5…`, `39e950b5…`, `2c177b52…`) | User intent: 「按照之前的方式再走一遍」；**禁止**报告内留 `待确认/空白/信息不足`；必须补真实评价链接；国科大→北航复用同一深度 |
| `国科大导师匹配调查汇报.md` (593 lines) | Screening exclusions, section depth, 茹静怡画像（会计/金融监管/AI+审计、实习+不压榨） |
| `北航导师匹配调查汇报.md` (621 lines) | Second-school repeatability, 会计系方向匹配 |
| `skill-creator` (workspace) | Frontmatter, progressive disclosure, bundled references, evals layout |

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
