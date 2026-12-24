{
  "results": {
    "client-billing": {
      "data": [
        {
          "clientId": "cl_harbour",
          "clientName": "Harbour Lane Bakery Ltd",
          "revenue": {
            "kpis": {
              "mrr": "310.00",
              "arr": null,
              "billedLast12Months": "3720.00",
              "lifetimeBilled": "9150.00",
              "averageInvoice": "381.25",
              "invoiceCount": 24
            },
            "months": [],
            "vatTerm": "VAT",
            "isVatRegistered": true,
            "hasUntyped": false
          }
        }
      ],
      "caveats": [
        "Voids and credit notes raised in the accounting system are not reflected in these figures.",
        "Only invoices Socket raised are counted. A practice that bills in its accounting system or by hand will show nothing here even though it is billing - check the provenance on this response.",
        "Monthly recurring revenue includes any weekly fees, which the billing planner never invoices. For a client on weekly fees it does not reconcile with the billed figures."
      ]
    },
    "billing-plan": {
      "data": {
        "plan": {
          "currentPlanId": "bp_1",
          "billingDate": "2027-03-01",
          "currentBillingTotal": "48210.00",
          "currentClientCount": 131,
          "previousBillingDate": "2027-02-01",
          "previousBillingTotal": "47105.00",
          "previousClientCount": 129,
          "status": "finalised",
          "approvalAvailable": false,
          "isRefreshing": false,
          "displayDecimalPlaces": 0,
          "issuesCount": 0,
          "unlinkedCount": 0,
          "hasInvoiceErrors": false,
          "hasUnpostedProposals": false,
          "hasUnresolvedArchivedClients": false
        },
        "clients": null,
        "months": [
          "2027-03",
          "2027-02",
          "2027-01"
        ]
      },
      "caveats": [
        "Figures are what the plan will bill, not what has been billed - a plan only becomes billing once it is approved and posts."
      ]
    }
  },
  "notAvailable": [],
  "provenance": {
    "source": "invoices",
    "explanation": "Socket raises this practice's invoices."
  },
  "period": {
    "from": "2026-03",
    "to": "2027-02"
  }
}
