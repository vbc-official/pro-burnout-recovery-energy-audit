# Auditing Energy Drains and Recovering From Chronic Burnout (Kiểm toán hao hụt năng lượng và phục hồi sau kiệt sức nghề nghiệp)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-burnout-recovery-energy-audit` | **License:** MIT

- **EN:** Provides a grounded, structured energy audit and phased burnout recovery plan to identify chronic stressors, triage unsustainable commitments, and rebuild sustainable capacity.
- **VI:** **Kiểm toán hao hụt năng lượng và phục hồi sau kiệt sức nghề nghiệp** - Cung cấp quy trình kiểm toán năng lượng thực tế và kế hoạch phục hồi burnout theo giai đoạn để nhận diện tác nhân gây căng thẳng, cắt giảm cam kết quá tải và tái tạo sức bền.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Auditing Energy Drains and Recovering From Chronic Burnout** (**Kiểm toán hao hụt năng lượng và phục hồi sau kiệt sức nghề nghiệp**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Experiencing persistent emotional exhaustion, cynicism, brain fog, or dread around work despite taking a weekend off.
- Conducting an honest energy audit to separate life-giving tasks from chronic energy vampires.
- Planning a realistic 4-week stabilization and boundary-reset protocol without quitting impulsively.
- Re-entering full workload sustainably after extended stress or leave.

**Sample Prompts (EN / VI):**
- *"Use `pro-burnout-recovery-energy-audit` to execute Auditing Energy Drains and Recovering From Chronic Burnout for my current project."*
- *"Áp dụng skill `pro-burnout-recovery-energy-audit` (Kiểm toán hao hụt năng lượng và phục hồi sau kiệt sức nghề nghiệp) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Auditing Energy Drains and Recovering From Chronic Burnout."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Burnout Is Structural, Not a Personal Failure: Bubble baths cannot fix an unsustainable 60-hour workload or toxic role mismatch.
- Subtraction Before Optimization: You cannot productivity-hack your way out of burnout; you must first drop, delegate, or defer load.
- Energy Across Four Dimensions: Track Physical, Emotional, Mental, and Purpose/Autonomy energy separately.
- Safety & Medical Boundary: Persistent clinical depression, panic, or physical symptoms require licensed healthcare support alongside workflow changes.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Current Symptoms & Duration** | How long exhaustion has lasted and primary signs (insomnia, cynicism, inability to focus, irritability). |
| **Weekly Commitments Inventory** | Work hours, caregiving/personal obligations, side projects, and commute/on-call load. |
| **Top Suspected Stressors** | Unclear expectations, toxic dynamics, constant context-switching, or lack of autonomy. |
| **Constraints & Runway** | Whether PTO/leave is available, financial flexibility, and immediate non-negotiable duties. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Current Symptoms & Duration": "<How long exhaustion has lasted and primary signs>",
  "Weekly Commitments Inventory": "<Work hours, caregiving/personal obligations, sid>",
  "Top Suspected Stressors": "<Unclear expectations, toxic dynamics, constant c>",
  "Constraints & Runway": "<Whether PTO/leave is available, financial flexib>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Conduct a 7-Day Energy & Stressor Audit
  - Score daily activities on two axes: Energy Gain/Drain (-3 to +3) and Control Level (High/Medium/Low).
  - Identify the top 3 recurring energy drains that can be eliminated, renegotiated, or buffered.

### Step 2: Execute Emergency Load Triage (Week 1)
  - Pause all non-essential side projects, committees, and stretch commitments for 30 days.
  - Script a calm conversation with manager/clients to defer low-priority deliverables or clarify top-3 priorities.

### Step 3: Rebuild Physiological & Rest Baselines (Weeks 1-2)
  - Protect 7-8 hours of sleep consistency, daily daylight/light movement, and screen-free wind-down.
  - Schedule true 'non-productive' rest where no learning, optimizing, or guilt is attached.

### Step 4: Renegotiate Structural Boundaries (Weeks 3-4)
  - Establish hard work-stop times, remove work chat from personal phone, and block recovery buffers after intense sprints.
  - Address root causes (role scope, missing support, or career misalignment) with concrete next steps.

### Step 5: Establish Early-Warning Guardrails
  - Define 3 personal 'yellow-light' burnout indicators (e.g., skipping lunch, Sunday dread, snapping at family) with automatic load-reduction triggers.
  - Schedule a 15-minute Sunday energy check-in to protect sleep and recovery blocks for the upcoming week.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- 30-Day Moratorium Rule: Say 'Not this month' to every new optional request during recovery.
- Active vs. Passive Rest Rule: Replace doomscrolling (false rest that drains mental energy) with genuine restorative rest (walks, sleep, offline hobbies).
- Healthcare Escalation Guardrail: If experiencing prolonged hopelessness, severe insomnia, or somatic symptoms, consult a qualified physician or therapist promptly.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Taking 3 days off only to work 12-hour days before and after to 'catch up', netting zero recovery.
- [!] Replacing work stress with intense 'self-improvement' schedules that feel like another job.
- [!] Blaming yourself for lacking grit instead of addressing broken workload expectations.
- [!] Making major irreversible life/career decisions while deeply sleep-deprived.

### Verification Checklist
- [ ] Energy Gain/Drain & Control Audit matrix.
- [ ] 30-Day Load Triage & Commitment Pause list.
- [ ] Manager/stakeholder workload-recalibration script.
- [ ] 4-Week Recovery Plan and personal Early-Warning Dashboard.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-burnout-recovery-energy-audit.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-burnout-recovery-energy-audit` (Windows) or `~/.gemini/config/plugins/pro-burnout-recovery-energy-audit` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-burnout-recovery-energy-audit/` into `.agents/skills/pro-burnout-recovery-energy-audit` or `.claude/skills/pro-burnout-recovery-energy-audit`.

### Repository Layout / Cấu trúc tệp
```text
pro-burnout-recovery-energy-audit/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-burnout-recovery-energy-audit/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
