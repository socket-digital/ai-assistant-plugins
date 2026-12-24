{
  "stages": [
    {
      "id": "st_new",
      "name": "New",
      "systemKey": null,
      "order": 1,
      "scope": "active",
      "isOpen": true,
      "rule": null
    },
    {
      "id": "st_disc",
      "name": "Discovery",
      "systemKey": null,
      "order": 2,
      "scope": "active",
      "isOpen": true,
      "rule": null
    },
    {
      "id": "st_sent",
      "name": "Proposal Sent",
      "systemKey": "proposal_sent",
      "order": 3,
      "scope": "active",
      "isOpen": false,
      "rule": null
    },
    {
      "id": "st_won",
      "name": "Won",
      "systemKey": "won",
      "order": 4,
      "scope": "won_lost",
      "isOpen": false,
      "rule": null
    },
    {
      "id": "st_lost",
      "name": "Lost",
      "systemKey": "lost",
      "order": 5,
      "scope": "won_lost",
      "isOpen": false,
      "rule": null
    }
  ],
  "lostReasons": [
    {
      "id": "lr_price",
      "name": "Price",
      "systemKey": null,
      "excludedFromWinRate": false,
      "rule": null
    },
    {
      "id": "lr_silent",
      "name": "No Response",
      "systemKey": null,
      "excludedFromWinRate": false,
      "rule": null
    }
  ],
  "sources": [
    {
      "id": "so_ref",
      "name": "Referral",
      "isSelectable": true
    }
  ]
}
