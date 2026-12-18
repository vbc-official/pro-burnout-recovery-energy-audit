#!/usr/bin/env python3
"""Python runner and input validator for pro-burnout-recovery-energy-audit."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "495",
  "slug": "pro-burnout-recovery-energy-audit",
  "title": "Auditing Energy Drains and Recovering From Chronic Burnout",
  "description": "Provides a grounded, structured energy audit and phased burnout recovery plan to identify chronic stressors, triage unsustainable commitments, and rebuild sustainable capacity.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Current Symptoms & Duration",
      "detail": "How long exhaustion has lasted and primary signs (insomnia, cynicism, inability to focus, irritability)."
    },
    {
      "field": "Weekly Commitments Inventory",
      "detail": "Work hours, caregiving/personal obligations, side projects, and commute/on-call load."
    },
    {
      "field": "Top Suspected Stressors",
      "detail": "Unclear expectations, toxic dynamics, constant context-switching, or lack of autonomy."
    },
    {
      "field": "Constraints & Runway",
      "detail": "Whether PTO/leave is available, financial flexibility, and immediate non-negotiable duties."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Conduct a 7-Day Energy & Stressor Audit",
      "actions": [
        "Score daily activities on two axes: Energy Gain/Drain (-3 to +3) and Control Level (High/Medium/Low).",
        "Identify the top 3 recurring energy drains that can be eliminated, renegotiated, or buffered."
      ]
    },
    {
      "stepTitle": "Execute Emergency Load Triage (Week 1)",
      "actions": [
        "Pause all non-essential side projects, committees, and stretch commitments for 30 days.",
        "Script a calm conversation with manager/clients to defer low-priority deliverables or clarify top-3 priorities."
      ]
    },
    {
      "stepTitle": "Rebuild Physiological & Rest Baselines (Weeks 1-2)",
      "actions": [
        "Protect 7-8 hours of sleep consistency, daily daylight/light movement, and screen-free wind-down.",
        "Schedule true 'non-productive' rest where no learning, optimizing, or guilt is attached."
      ]
    },
    {
      "stepTitle": "Renegotiate Structural Boundaries (Weeks 3-4)",
      "actions": [
        "Establish hard work-stop times, remove work chat from personal phone, and block recovery buffers after intense sprints.",
        "Address root causes (role scope, missing support, or career misalignment) with concrete next steps."
      ]
    },
    {
      "stepTitle": "Establish Early-Warning Guardrails",
      "actions": [
        "Define 3 personal 'yellow-light' burnout indicators (e.g., skipping lunch, Sunday dread, snapping at family) with automatic load-reduction triggers.",
        "Schedule a 15-minute Sunday energy check-in to protect sleep and recovery blocks for the upcoming week."
      ]
    }
  ],
  "rules": [
    "30-Day Moratorium Rule: Say 'Not this month' to every new optional request during recovery.",
    "Active vs. Passive Rest Rule: Replace doomscrolling (false rest that drains mental energy) with genuine restorative rest (walks, sleep, offline hobbies).",
    "Healthcare Escalation Guardrail: If experiencing prolonged hopelessness, severe insomnia, or somatic symptoms, consult a qualified physician or therapist promptly."
  ],
  "pitfalls": [
    "Taking 3 days off only to work 12-hour days before and after to 'catch up', netting zero recovery.",
    "Replacing work stress with intense 'self-improvement' schedules that feel like another job.",
    "Blaming yourself for lacking grit instead of addressing broken workload expectations.",
    "Making major irreversible life/career decisions while deeply sleep-deprived."
  ],
  "checklist": [
    "Energy Gain/Drain & Control Audit matrix.",
    "30-Day Load Triage & Commitment Pause list.",
    "Manager/stakeholder workload-recalibration script.",
    "4-Week Recovery Plan and personal Early-Warning Dashboard."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
