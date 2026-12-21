___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "displayName": "Rewuu Feedback Forms",
  "categories": [
    "SURVEY"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Rewuu"
  },
  "description": "Rewuu builds AI customer feedback software. Rewuu Feedback Forms is a Google Tag Manager tag template that adds your form to your pages and sends a dataLayer event when a visitor opens it.",
  "containerContexts": [
    "WEB"
  ],
  "securityGroups": []
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "formLink",
    "displayName": "Feedback form link",
    "simpleValueType": true,
    "help": "Paste the public link of your Rewuu feedback form (for example https://rewuu.com/f/your-form-id).",
    "valueHint": "https://rewuu.com/f/your-form-id",
    "valueValidators": [
      {
        "type": "NON_EMPTY",
        "errorMessage": "Enter your Rewuu feedback form link."
      },
      {
        "type": "REGEX",
        "args": [
          "^https://rewuu\\.com/f/[A-Za-z0-9_-]+/?$"
        ],
        "errorMessage": "Enter a Rewuu feedback form link such as https://rewuu.com/f/your-form-id."
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "showAs",
    "displayName": "Show as",
    "selectItems": [
      {
        "value": "button",
        "displayValue": "Button (floating)"
      },
      {
        "value": "inline",
        "displayValue": "Inline button"
      }
    ],
    "defaultValue": "button",
    "simpleValueType": true
  },
  {
    "type": "TEXT",
    "name": "eventName",
    "displayName": "Event name",
    "defaultValue": "rewuu_feedback_open",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY",
        "errorMessage": "Enter an event name."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const setInWindow = require('setInWindow');
const queryPermission = require('queryPermission');

const launcherUrl =
  'https://cdn.jsdelivr.net/gh/madashti23/rewuu-gtm-template@26fa9eb5a5cf6c19d44083d4d8180cf9cf6e655b/launcher.js';

if (!queryPermission('inject_script', launcherUrl)) {
  data.gtmOnFailure();
} else {
  setInWindow(
    '__rewuuFeedbackConfig',
    {
      formLink: data.formLink,
      showAs: data.showAs || 'button',
      eventName: data.eventName || 'rewuu_feedback_open'
    },
    true
  );
  injectScript(launcherUrl, data.gtmOnSuccess, data.gtmOnFailure);
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.jsdelivr.net/*"
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "__rewuuFeedbackConfig"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Created on 12/21/2026, 4:30:00 PM


