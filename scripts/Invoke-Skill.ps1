<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-burnout-recovery-energy-audit.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-burnout-recovery-energy-audit'
)

$ErrorActionPreference = 'Stop'
$SkillId = '495'
$SkillSlug = 'pro-burnout-recovery-energy-audit'
$RepoUrl = 'https://github.com/vbc-official/pro-burnout-recovery-energy-audit.git'

$RequiredInputs = @(
    @{ Field = 'Current Symptoms & Duration'; Detail = 'How long exhaustion has lasted and primary signs (insomnia, cynicism, inability to focus, irritability).' },
    @{ Field = 'Weekly Commitments Inventory'; Detail = 'Work hours, caregiving/personal obligations, side projects, and commute/on-call load.' },
    @{ Field = 'Top Suspected Stressors'; Detail = 'Unclear expectations, toxic dynamics, constant context-switching, or lack of autonomy.' },
    @{ Field = 'Constraints & Runway'; Detail = 'Whether PTO/leave is available, financial flexibility, and immediate non-negotiable duties.' }
)
$Checklist = @(
    'Energy Gain/Drain & Control Audit matrix.',
    '30-Day Load Triage & Commitment Pause list.',
    'Manager/stakeholder workload-recalibration script.',
    '4-Week Recovery Plan and personal Early-Warning Dashboard.'
)

$WorkflowSteps = @(
    @{ Step = 'Conduct a 7-Day Energy & Stressor Audit'; Actions = @('Score daily activities on two axes: Energy Gain/Drain (-3 to +3) and Control Level (High/Medium/Low).', 'Identify the top 3 recurring energy drains that can be eliminated, renegotiated, or buffered.') },
    @{ Step = 'Execute Emergency Load Triage (Week 1)'; Actions = @('Pause all non-essential side projects, committees, and stretch commitments for 30 days.', 'Script a calm conversation with manager/clients to defer low-priority deliverables or clarify top-3 priorities.') },
    @{ Step = 'Rebuild Physiological & Rest Baselines (Weeks 1-2)'; Actions = @('Protect 7-8 hours of sleep consistency, daily daylight/light movement, and screen-free wind-down.', 'Schedule true ''non-productive'' rest where no learning, optimizing, or guilt is attached.') },
    @{ Step = 'Renegotiate Structural Boundaries (Weeks 3-4)'; Actions = @('Establish hard work-stop times, remove work chat from personal phone, and block recovery buffers after intense sprints.', 'Address root causes (role scope, missing support, or career misalignment) with concrete next steps.') },
    @{ Step = 'Establish Early-Warning Guardrails'; Actions = @('Define 3 personal ''yellow-light'' burnout indicators (e.g., skipping lunch, Sunday dread, snapping at family) with automatic load-reduction triggers.', 'Schedule a 15-minute Sunday energy check-in to protect sleep and recovery blocks for the upcoming week.') }
)
$Rules = @(
    '30-Day Moratorium Rule: Say ''Not this month'' to every new optional request during recovery.',
    'Active vs. Passive Rest Rule: Replace doomscrolling (false rest that drains mental energy) with genuine restorative rest (walks, sleep, offline hobbies).',
    'Healthcare Escalation Guardrail: If experiencing prolonged hopelessness, severe insomnia, or somatic symptoms, consult a qualified physician or therapist promptly.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Auditing Energy Drains and Recovering From Chronic Burnout'
            Category = 'Career, Productivity & Creator'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
