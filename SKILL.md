---
name: advisor-matching-survey
description: Use when the user asks for advisor/mentor/professor matching, graduate advisor selection, 保研/考研/申博选导师, 导师信息调研, 导师评价溯源, 导师匹配调查汇报, or a structured Chinese Markdown advisor matching report. Reads or proactively builds a mentor table from Excel/CSV/webpages, extracts the student profile and constraints (direction fit, internship freedom, low-pressure culture), screens 6–8 candidates, deep-researches each with verified links, and writes a source-grounded report. Do NOT use for writing emails to an existing advisor (use advisor-update-writer), private long-term advisor preference profiles (use advisor-profile-maintainer), or Socratic thesis coaching (use paper-mentor).
---

# Advisor Matching Survey

Produce a **source-grounded advisor matching report**, not a generic recommendation list. Quality bar from pilot runs (full faculty list → 6–8 shortlist, multi-hundred-line reports): **research first, verify every link, delete unresolved placeholders, never invent evaluations or URLs**.

## When To Use / When Not To

| Use this skill | Use something else |
|---|---|
| Pick among many professors with a table or only a school/college name | One-off fact lookup about a single professor → web search |
| Need internship-friendly / culture / direction-fit ranking with evidence | Private notes about *your* advisor's feedback style → advisor-profile-maintainer |
| Final Markdown survey with traceability section | Weekly progress email to advisor → advisor-update-writer |
| 保研/考研/申博选导师、导师匹配汇报 | Virtual thesis coach / paper grading → paper-mentor |

## Core Inputs

Collect from conversation, attachments, and project context:

- **Student profile**: name, school, major, ranking/GPA, research interests, research & internship experience, skills, target program/degree.
- **Hard preferences**: direction fit, internship freedom, low-pressure/non-exploitative culture, location, supervisor title, 招生风险.
- **Advisor table**: Excel/CSV/Markdown/webpage/list, or only a school/college/program name.
- **Prior report**: if present, read it first and match or exceed its structure, depth, and evidence standard.

Do not stop because the table is missing — **build it proactively**.

## Python 环境说明

**skillsplace** 是维护者自用的 conda 环境名，**不是**公共依赖包，也 **不是** 使用本 skill 的硬性前提。

- **建议**：自行创建专属 conda/venv，安装 Excel 解析等实际用到的包（如 `openpyxl`、`pandas`）。
- 文档中的路径仅为维护者示例；可用任意环境名，或通过 `SKILLSPLACE_PYTHON` / 激活后的 `$CONDA_PREFIX` 指定解释器。

## Workflow

### 0. Build Or Read The Advisor Table

**A — User provided file** (Excel/CSV/image/paste): read directly.

- Excel: Python + openpyxl in a **dedicated conda/venv**（维护者示例名 skillsplace；见上文「Python 环境说明」）。
- CSV / pasted table: read or pandas.
- Image table: OCR/read or ask for text export.

**B — Only school/college/program** (no file): **fetch now**, do not ask the user to supply a table first.

1. Search official faculty pages: `[学校] [学院] 师资/导师/faculty`, `[学校] MPAcc/专硕 师资`.
2. Fetch list + profile pages → name, title, 博/硕导, direction, email, homepage, roles.
3. Supplement: admissions pages, lab pages, Google Scholar / Semantic Scholar / OpenAlex / CNKI / DBLP as relevant.
4. Search public evaluation channels: 知乎, 小红书, 微信, 豆瓣, 小木虫, GitHub, PI Review, 保研论坛, experience posts.
5. Normalize to: `姓名 | 单位/项目 | 职称 | 博/硕导 | 研究方向 | 邮箱 | 主页 | 初始评价/备注 | 来源`.

**C — Incomplete table**: enrich missing direction/email/evaluation from web before screening.

Record source URLs beside every fact. See [`references/evaluation-channels.md`](references/evaluation-channels.md) for platform patterns.

### 1. Extract Student Profile And Matching Criteria

Summarize the student, then define weighted dimensions. Defaults when unspecified:

| 维度 | 默认权重 | 判断要点 |
|---|---:|---|
| 方向匹配 | 30% | 专业、兴趣、方法技能、论文主题交集 |
| 实习友好度 | 20% | 专硕政策、导师风格、企业合作、是否允许外出实习 |
| 组内氛围/不压榨 | 20% | 学生评价、毕业去向、push 风险、公开争议 |
| 学术资源 | 15% | 项目、论文、平台、合作、培养记录 |
| 招生可行性 | 15% | 名额、竞争、职务繁忙度、方向冷热 |

Adjust when the user states priorities. For accounting/finance students who need internships, treat **「能去实习」** and **「不压榨」** as first-class constraints.

### 2. Screen To 6–8 Candidates

From the full table, pick a manageable shortlist.

**Prefer**: direction overlap; applied/industry-facing work when internships matter; enough public evidence to evaluate.

**Down-rank or exclude**:

- Pure theory/math/operations unless the student has strong quant background.
- Unrelated regional/industrial econ or marketing unless wanted.
- Public/internal **避雷**, high-pressure, or exploitative signals.
- Severe evidence gaps after reasonable enrichment.
- Patterns from real runs: 纯运筹/理论 push 型、纯产经/区域/营销（与会计审计交叉诉求无关）、表格内明确「避雷」或「非常 push」且学生要「不压榨」.

Output a screening table: name, title, direction, match reason, risks, source basis.

### 3. Deep Research Each Candidate

Per shortlisted advisor, gather:

- Basic profile (official title, degrees, supervisor status, roles, email, homepage).
- Research (directions, grants, representative output, student training).
- **Representative publications**: ~5 items with DOI or stable links.
- **Student evaluation**: public URLs or clearly labeled internal table notes.
- **Internship friendliness** and **group culture**: evidence-based; state uncertainty honestly.
- **Contact feasibility**: email/homepage present; note if the advisor is administratively overloaded.

**Parallel execution** (Cursor Task/subagents when available): one worker per advisor. Each prompt must be self-contained:

```
调查 [学校] [学院] 导师 [姓名]（邮箱：[email]）。
研究方向：[from table]。
学生评价（如有）：[quote]
必须调查：学术背景、5篇代表论文（含DOI/链接）、公开学生评价、实习友好度与组内氛围、个人主页。
规则：不得编造链接或评价；打不开的 URL 如实说明；结果写入 [path]/[学校]_[姓名].md
```

If workers return text but fail to write files, extract from their output before synthesis.

Without subagents: batch sequentially; keep per-advisor source notes.

### 4. Verify Evidence And Links (Mandatory)

This step exists because users explicitly rejected reports full of `待确认` / `信息不足` / `空白` / `<Ref>`.

- **Open or fetch every URL** in the final report. Use browser tools for JS-heavy, login-sensitive, or anti-bot pages.
- Do not include guessed, malformed, or unvisited URLs.
- Replace placeholders with researched facts when possible.
- If a point truly cannot be verified, **omit the empty field** in the main section; mention limitation only in concise risk/source notes — not as a TODO for the user.
- Label sources: `官方`, `论文/数据库`, `公开评价`, `内部表格`, `推断`.
- Keep URL/DOI in section 十 for every claim that affects ranking.

The report should read **finished**, not like a worksheet.

### 5. Write The Report

Filename: `[学校/学院]导师匹配调查汇报.md` unless specified.

Full section skeleton: [`references/report-template.md`](references/report-template.md).

Minimum content per advisor section:

- 一句话标签 + 推荐级别（重点推荐 / 谨慎 / 备选）
- 基本信息 / 学术背景 / 与学生匹配点 / 实习与氛围评估 / 代表性论文 / 推荐指数

**Rating scale**

- ★★★★★: strong direction fit + internship-friendly + low-pressure evidence + resources
- ★★★★☆: mostly strong, 1–2 manageable risks
- ★★★☆☆: relevant but clear limits, gaps, or competition
- ★★☆☆☆ or lower: major mismatch or reputation/pressure risk

**Final sections** (borrowed from successful runs + academic-mentor-style contact planning):

- 综合评估矩阵
- 第一/二/三梯队推荐 + **联系策略**（邮件要点、需向导师确认的问题、难度：easy/moderate/competitive）
- 实习/培养政策背景
- 风险提示 + 结论
- 信息溯源 + 进一步溯源渠道建议

End with:

`*本报告基于公开信息与已提供材料整理，具体导师选择建议结合保研/考研/申博面试沟通与学长学姐反馈进一步确认。*`

### 6. Self-Check Before Delivery

- [ ] Table source documented (provided vs built from web).
- [ ] Shortlist size and exclusion reasons explicit.
- [ ] Every candidate has basic info, fit, internship/culture, papers, rating.
- [ ] All URLs were visited or labeled as internal-only.
- [ ] **No** `待确认` / `信息不足` / `空白` / `<Ref>` in body text.
- [ ] Public claims traceable; internal table quotes labeled.
- [ ] Matches or exceeds prior report depth if one existed.

## Practical Search Patterns

```
[学校] [学院] [姓名]
[学校] [姓名] 导师 / 评价 / 实习
[学校] [姓名] 小红书 OR 知乎 OR 小木虫 OR GitHub OR PI Review
[姓名] DOI
[姓名] Google Scholar OR Semantic Scholar OR OpenAlex
```

Use quoted Chinese names and title variants. Prefer multiple query phrasings.

## Quality Principles (from fused sources)

1. **Never invent** evaluations, papers, or links (paper-mentor / academic-mentor integrity rule).
2. **Do the fetch step** — a polished template with empty cells is worse than a shorter verified report.
3. **Repeatability** — when the user says「按照之前的方式再走一遍」, clone the prior report's structure for a new school/table.
4. **Boundary** — this skill discovers and ranks *external* advisors from public sources; it does not maintain a private psychological profile of one known advisor.

## Bundled References

| File | Purpose |
|---|---|
| [`references/report-template.md`](references/report-template.md) | Full Markdown report skeleton |
| [`references/evaluation-channels.md`](references/evaluation-channels.md) | Public evaluation platforms & search tips |
| [`references/fusion-sources.md`](references/fusion-sources.md) | Provenance of this skill (conversations + marketplace skills) |
