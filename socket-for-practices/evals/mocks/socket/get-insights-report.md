{
  "results": {
    "headlines": {
      "data": {
        "billedTotal": "561300.00",
        "billedRecurring": "522900.00",
        "billedOneOff": "38400.00",
        "activeClients": 129,
        "activeClientsDelta": 7,
        "averageRecurringFee": "362.00",
        "averageRecurringFeeDelta": "11.00",
        "expectedTotal": "146900.00",
        "expectedRecurring": "142500.00",
        "expectedOneOff": "4400.00",
        "expectedThrough": "2027-05"
      },
      "caveats": [
        "Voids and credit notes raised in the accounting system are not reflected in these figures."
      ]
    },
    "recurring-base-movement": {
      "data": {
        "opening": "41200.00",
        "newFees": "6900.00",
        "expansion": "2300.00",
        "contraction": "900.00",
        "lost": "2800.00",
        "closing": "46700.00",
        "net": "5500.00",
        "openingMonth": "2026-03",
        "closingMonth": "2027-02",
        "openingClients": 122,
        "closingClients": 129,
        "newClients": 15,
        "expansionClients": 21,
        "contractionClients": 6,
        "lostClients": 8,
        "movedClients": 50,
        "hasComparableMonths": true
      },
      "caveats": [
        "Measured on contracted fees from billing plans, not on invoices actually raised."
      ]
    },
    "win-rate": {
      "data": {
        "months": [],
        "ratePercentage": "61.5",
        "rateByValuePercentage": "58.2",
        "wonProposals": 32,
        "lostProposals": 20,
        "wonValue": "118400.00",
        "lostValue": "85100.00",
        "hasThinSample": false
      },
      "caveats": []
    },
    "proposal-pipeline": {
      "data": {
        "buckets": [
          {
            "bucket": "sent",
            "label": "Awaiting Client",
            "proposals": 9,
            "value": "31200.00"
          },
          {
            "bucket": "draft",
            "label": "Draft",
            "proposals": 5,
            "value": "14400.00"
          }
        ],
        "openProposals": 14,
        "openValue": "45600.00"
      },
      "caveats": [
        "Recurring amounts here are annualised - a monthly fee counted twelve times - so they are a yearly contracted value, not a monthly one and not an amount billed."
      ]
    },
    "total-billing": {
      "data": {
        "months": [
          {
            "month": "2027-01",
            "label": "Jan 27",
            "recurring": "45900.00",
            "activation": "0.00",
            "onCompletion": "0.00",
            "adHoc": "2100.00",
            "oneOff": "2100.00",
            "total": "48000.00",
            "isForecast": false,
            "isCurrentMonth": false
          },
          {
            "month": "2027-02",
            "label": "Feb 27",
            "recurring": "46400.00",
            "activation": "0.00",
            "onCompletion": "0.00",
            "adHoc": "705.00",
            "oneOff": "705.00",
            "total": "47105.00",
            "isForecast": false,
            "isCurrentMonth": false
          },
          {
            "month": "2027-03",
            "label": "Mar 27",
            "recurring": "47100.00",
            "activation": "0.00",
            "onCompletion": "0.00",
            "adHoc": "0.00",
            "oneOff": "1110.00",
            "total": "48210.00",
            "isForecast": true,
            "isCurrentMonth": true
          },
          {
            "month": "2027-04",
            "label": "Apr 27",
            "recurring": "47700.00",
            "activation": "0.00",
            "onCompletion": "0.00",
            "adHoc": "0.00",
            "oneOff": "1600.00",
            "total": "49300.00",
            "isForecast": true,
            "isCurrentMonth": false
          }
        ],
        "monthsBack": 12,
        "monthsForward": 3
      },
      "caveats": [
        "The months after the current one are forecast from billing plans, not billed. Each month carries `isForecast`; do not add forecast months into a billed total.",
        "This report always covers twelve months back and three forward; it does not follow a requested period."
      ]
    },
    "coverage": {
      "data": {
        "hasBilling": true,
        "hasActiveProposals": true,
        "historyStartsAt": "2025-06",
        "clientsOnPlan": 129,
        "activeClients": 140
      },
      "caveats": []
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
