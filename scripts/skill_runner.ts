import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
