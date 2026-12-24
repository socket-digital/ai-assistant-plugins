{
  "agentRunId": "run_1",
  "status": "completed",
  "plan": {
    "clients": [
      {
        "name": "Harbour Lane Bakery Ltd",
        "entityType": "limited_company",
        "contacts": [],
        "revenue": 400000,
        "employees": 4,
        "registrationNumber": "",
        "financialYearEnd": "",
        "isPrimary": true
      }
    ],
    "clientMatches": [
      {
        "clientId": "cl_harbour",
        "name": "Harbour Lane Bakery Ltd",
        "confidence": 100,
        "matchReason": "Client being renewed.",
        "forClientName": "Harbour Lane Bakery Ltd",
        "existingClient": {
          "id": "cl_harbour",
          "name": "Harbour Lane Bakery Ltd",
          "status": "active"
        }
      }
    ],
    "painPoints": [],
    "services": [],
    "customProjects": [],
    "pricingTemplateId": "",
    "designTemplateId": "",
    "missingFields": [],
    "notes": [],
    "summary": "Renewal of #1042.",
    "renewalDiff": {
      "baseProposalId": "pr_1042",
      "baseProposalRationale": "The only proposal in force.",
      "serviceDecisions": [
        {
          "oldProposalLineId": "ln_accounts",
          "action": "keep",
          "newAvailableProposalLineId": "",
          "drivers": [],
          "rationale": "No change. Moves to today's pricing menu."
        },
        {
          "oldProposalLineId": "ln_vat",
          "action": "keep",
          "newAvailableProposalLineId": "",
          "drivers": [],
          "rationale": "No change."
        }
      ],
      "additions": [],
      "recommendedApproach": "minor_adjustment",
      "recommendedApproachRationale": "Every service stays and moves to today's pricing menu."
    }
  },
  "unsubmittedReason": null,
  "error": null,
  "canRetry": false,
  "progress": null,
  "retryAfterSeconds": null
}
