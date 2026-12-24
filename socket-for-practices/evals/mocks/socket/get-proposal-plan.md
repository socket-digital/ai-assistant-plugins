{
  "agentRunId": "run_1",
  "status": "completed",
  "plan": {
    "clients": [
      {
        "name": "Saltmarsh Kitchens Ltd",
        "entityType": "limited_company",
        "contacts": [
          {
            "firstName": "Dev",
            "lastName": "Rowan",
            "email": "",
            "phone": ""
          }
        ],
        "revenue": 400000,
        "employees": 6,
        "registrationNumber": "",
        "financialYearEnd": "2027-06-30",
        "isPrimary": true
      }
    ],
    "clientMatches": [],
    "painPoints": [
      {
        "description": "Behind on VAT returns",
        "forClientName": "Saltmarsh Kitchens Ltd"
      }
    ],
    "services": [
      {
        "serviceId": "sv_accounts",
        "forClientName": "Saltmarsh Kitchens Ltd",
        "sectionName": "Compliance",
        "name": "Year-End Accounts",
        "billingMethod": "monthly",
        "drivers": [],
        "confidence": "high",
        "confidenceReason": "Asked for on the call.",
        "isExtra": false,
        "manualFee": ""
      },
      {
        "serviceId": "sv_vat",
        "forClientName": "Saltmarsh Kitchens Ltd",
        "sectionName": "Compliance",
        "name": "VAT Returns",
        "billingMethod": "monthly",
        "drivers": [],
        "confidence": "high",
        "confidenceReason": "Asked for on the call.",
        "isExtra": false,
        "manualFee": ""
      },
      {
        "serviceId": "sv_payroll",
        "forClientName": "Saltmarsh Kitchens Ltd",
        "sectionName": "Payroll",
        "name": "Payroll",
        "billingMethod": "monthly",
        "drivers": [],
        "confidence": "low",
        "confidenceReason": "Headcount given, pay frequency not mentioned.",
        "isExtra": false,
        "manualFee": ""
      }
    ],
    "customProjects": [],
    "pricingTemplateId": "",
    "designTemplateId": "",
    "missingFields": [
      {
        "category": "contact_email",
        "description": "No email address for Dev Rowan. It is needed to send the proposal.",
        "forClientName": "Saltmarsh Kitchens Ltd"
      }
    ],
    "notes": [],
    "summary": "Compliance and payroll for a growing kitchen fitter.",
    "renewalDiff": null
  },
  "unsubmittedReason": null,
  "error": null,
  "canRetry": false,
  "progress": null,
  "retryAfterSeconds": null
}
