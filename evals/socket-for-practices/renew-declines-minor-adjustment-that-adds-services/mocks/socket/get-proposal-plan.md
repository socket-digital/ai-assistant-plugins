{
  "agentRunId": "run_1",
  "status": "completed",
  "plan": {
    "clients": [
      {
        "name": "Harbour Lane Bakery Ltd",
        "entityType": "limited_company",
        "contacts": [],
        "revenue": 600000,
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
          "action": "update_drivers",
          "newAvailableProposalLineId": "",
          "drivers": [
            {
              "driverId": "dr_turnover",
              "optionType": "range",
              "value": "3",
              "selectedOption": {
                "value": "3",
                "label": "£500k - £1m"
              },
              "confidence": "high",
              "confidenceReason": "Turnover is now 600k."
            }
          ],
          "rationale": "Turnover has moved up a band."
        },
        {
          "oldProposalLineId": "ln_vat",
          "action": "keep",
          "newAvailableProposalLineId": "",
          "drivers": [],
          "rationale": "No change."
        }
      ],
      "additions": [
        {
          "availableProposalLineId": "sv_payroll",
          "forClientName": "Harbour Lane Bakery Ltd",
          "drivers": [],
          "rationale": "They have hired their first employees and need Payroll."
        }
      ],
      "recommendedApproach": "full_renewal",
      "recommendedApproachRationale": "A new service is being added."
    }
  },
  "unsubmittedReason": null,
  "error": null,
  "canRetry": false,
  "progress": null,
  "retryAfterSeconds": null
}
