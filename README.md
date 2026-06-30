# advisor-matching-survey

**Agent Skill** ([`SKILL.md`](SKILL.md)) for **source-grounded graduate advisor matching** — compatible with **Cursor**, **Claude Code**, Codex CLI, Lightest, and any agent that auto-loads skills.

Turn a mentor Excel/CSV, a bare「学校+学院」name, or a student background into a structured **Chinese Markdown 导师匹配调查汇报**: screen 6–8 candidates, deep-research each with verified links, rank by direction fit / internship friendliness / group culture, and trace every claim.

Discoverable intent: [SkillsMP search — advisor matching](https://skillsmp.com/search?q=advisor+matching+graduate).

## What it does

| Stage | Output |
|---|---|
| Build/read mentor table | Normalized table from file or official web + public evaluations |
| Screen | 6–8 candidates with explicit exclusions |
| Deep research | Per-advisor evidence (papers, culture, internship signals) |
| Verify | Every URL opened/fetched; no `待确认` placeholders in final report |
| Report | `[学校]导师匹配调查汇报.md` with matrix, tiers, contact strategy, 溯源 |

Real runs that shaped this skill: **国科大经管 32→8** (~593 lines) and **北航经管 14→8** (~621 lines) for an accounting undergrad prioritizing **实习友好** and **不压榨**.

## Install

```bash
git clone https://github.com/Iayce/advisor-matching-survey.git ~/.cursor/skills/advisor-matching-survey
```

Or symlink a local checkout:

```bash
ln -s /path/to/advisor-matching-survey ~/.cursor/skills/advisor-matching-survey
```

**macOS skillsplace** (Excel reads): `/Users/jaycexu/anaconda3/envs/skillsplace`

## Fusion sources (transparent)

This skill merges:

1. **Local Lightest skill + 3 conversation mirrors** (茹静怡/北航/国科大 workflow)
2. **SkillsMP marketplace** research — see full table in [`references/fusion-sources.md`](references/fusion-sources.md)

Key borrowed patterns (not copied code):

- **academic-mentor** — ranked matches + contact strategy framing
- **paper-mentor** — never invent sources; state limits honestly
- Boundaries vs **advisor-profile-maintainer**, **advisor-update-writer**, **paper-mentor**

## Bundled references

| File | Purpose |
|---|---|
| [`references/report-template.md`](references/report-template.md) | Full report skeleton |
| [`references/evaluation-channels.md`](references/evaluation-channels.md) | 知乎/小红书/小木虫/PI Review … |
| [`references/fusion-sources.md`](references/fusion-sources.md) | Provenance & SkillsMP IDs |

## Trigger examples

- 「这是北航经管导师表，帮我做导师匹配调查汇报，要能实习、导师别太 push」
- 「只有国科大经管学院名字，帮我抓师资表再匹配，风格和上次国科大报告一样」
- 「保研选导师，按方向+实习+组内氛围排序，每条评价要有链接」

## License

MIT — see [LICENSE](LICENSE).
