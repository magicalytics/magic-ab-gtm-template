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
  "securityGroups": [],
  "displayName": "Magic A/B by Magicalytics",
  "categories": [
    "EXPERIMENTATION",
    "ANALYTICS"
  ],
  "brand": {
    "id": "brand_magicalytics",
    "displayName": "Magicalytics"
  },
  "description": "Magic A/B: simple split-URL A/B tests that report to GA4. Sends visitors to the original or a variant page and records an experience_impression event. Requires a Magicalytics license key.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "RADIO",
    "name": "tagMode",
    "displayName": "What this tag does",
    "simpleValueType": true,
    "defaultValue": "test",
    "radioItems": [
      {
        "value": "test",
        "displayValue": "Runs one A/B test"
      },
      {
        "value": "loader",
        "displayValue": "Loader: holds the Google tag while a visitor is sent to a variant"
      }
    ],
    "help": "Test: create one per A/B test, on an Initialization trigger. Loader: create just one per container and set it in your Google tag under Advanced Settings > Tag Sequencing > \"Fire a tag before Google tag fires\". The Loader runs no tests itself; it holds the Google tag back while a visitor is sent to a variant, so GA4 does not record a page_view for the page being left."
  },
  {
    "type": "GROUP",
    "name": "account",
    "displayName": "Account",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "TEXT",
        "name": "licenseKey",
        "displayName": "License key",
        "simpleValueType": true,
        "help": "Copy this from your Magicalytics account page. Your plan, subscription status and renewal/end date appear in the browser console when you use GTM Preview, and on your account page.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^[A-Za-z0-9_-]{8,64}$"
            ],
            "errorMessage": "That doesn't look like a Magicalytics license key."
          }
        ]
      },
      {
        "type": "LABEL",
        "name": "licenseNote",
        "displayName": "Your plan and subscription end date are shown in the browser console in GTM Preview (right-click > Inspect > Console)."
      },
      {
        "type": "TEXT",
        "name": "scriptHost",
        "displayName": "Script server (no longer used)",
        "simpleValueType": true,
        "help": "No longer used: the template always loads its script from the Magicalytics server. Hidden in every tag.",
        "enablingConditions": [
          {
            "paramName": "scriptHost",
            "type": "EQUALS",
            "paramValue": "__never_shown__"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "finishedTests",
        "displayName": "Finished tests (older setting)",
        "simpleValueType": true,
        "valueHint": "e.g. test-123, test-124",
        "help": "Kept only for tags that already use it. To end a test, open that test's tag and set Test status to Finished.",
        "enablingConditions": [
          {
            "paramName": "finishedTests",
            "type": "PRESENT"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "testGroup",
    "displayName": "Test",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "RADIO",
        "name": "testStatus",
        "displayName": "Test status",
        "simpleValueType": true,
        "defaultValue": "running",
        "radioItems": [
          {
            "value": "running",
            "displayValue": "Running"
          },
          {
            "value": "ended",
            "displayValue": "Finished: end this test and stop collecting data (then Save and Publish)"
          }
        ],
        "help": "To finish a test, choose Finished, save the tag and publish the container. Everyone then sees the original page, no more impressions or visit data are recorded for this test, and its visitors are freed for other tests. Leave the tag in place for a few weeks so returning visitors are freed too, then delete it."
      },
      {
        "type": "TEXT",
        "name": "testId",
        "displayName": "Test ID",
        "simpleValueType": true,
        "help": "A short name for this test, e.g. test-123. Letters, numbers, - and _ only. Don't change it while the test is running: it keeps returning visitors on the same variant and labels results in GA4.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^[A-Za-z0-9_-]{1,32}$"
            ],
            "errorMessage": "Use up to 32 letters, numbers, - or _."
          }
        ],
        "valueHint": "e.g. test-123"
      },
      {
        "type": "TEXT",
        "name": "testName",
        "displayName": "Test name (for reports)",
        "simpleValueType": true,
        "help": "A readable name for GA4, e.g. Test 123. Default audience names use it: \"Control - Test 123\" and \"Variant - Test 123\". If empty, the Test ID is used.",
        "valueHint": "e.g. Test 123"
      },
      {
        "type": "TEXT",
        "name": "endDate",
        "displayName": "End date (optional)",
        "simpleValueType": true,
        "valueHint": "YYYY-MM-DD",
        "help": "The test ends automatically at the start of this date (midnight UTC), exactly as if you chose Ended.",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^(\\d{4}-\\d{2}-\\d{2})?$"
            ],
            "errorMessage": "Use the format YYYY-MM-DD, e.g. 2027-01-31."
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "matchType",
        "displayName": "Original page URL",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "equals",
            "displayValue": "Equals"
          },
          {
            "value": "contains",
            "displayValue": "Contains"
          },
          {
            "value": "startsWith",
            "displayValue": "Starts with"
          },
          {
            "value": "wildcard",
            "displayValue": "Matches pattern (use * as a wildcard)"
          },
          {
            "value": "regex",
            "displayValue": "Matches regular expression"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "equals"
      },
      {
        "type": "TEXT",
        "name": "matchValue",
        "displayName": "",
        "simpleValueType": true,
        "help": "For example example.com/example-page, or just /example-page. Query strings and a trailing / are ignored. For a group of pages use a pattern like /example-section/* and put * in the variant URL too, e.g. /example-section-b/*.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "valueHint": "e.g. /example-page"
      },
      {
        "type": "TEXT",
        "name": "originalWeight",
        "displayName": "Original page weight",
        "simpleValueType": true,
        "help": "Share of test visitors who stay on the original page. Weights are relative: 50 and 50 is an even split, 70 and 30 sends 70% to the original.",
        "defaultValue": "50",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^\\d+(\\.\\d+)?$"
            ]
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "variants",
        "displayName": "Variants",
        "help": "One row per variant page. ID is a short label such as b or c. URL can be a full address or a path. Query strings and UTMs are carried over automatically.",
        "simpleTableColumns": [
          {
            "defaultValue": "b",
            "displayName": "ID",
            "name": "id",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^[A-Za-z0-9_-]{1,16}$"
                ]
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Variant URL",
            "name": "url",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "valueHint": "/example-page-b"
          },
          {
            "defaultValue": "50",
            "displayName": "Weight",
            "name": "weight",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^\\d+(\\.\\d+)?$"
                ]
              }
            ]
          }
        ],
        "newRowButtonText": "Add variant",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "traffic",
        "displayName": "% of visitors in the test",
        "simpleValueType": true,
        "help": "Visitors outside this share always see the original page and are not reported.",
        "defaultValue": "100",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^(100|[1-9]?\\d)(\\.\\d+)?$"
            ],
            "errorMessage": "Enter a number from 0 to 100."
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "exclusive",
        "checkboxText": "Exclusive test",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tick to keep this test's visitors separate: only visitors who are in no other test can join, and once in, they won't join any other test. Leave unticked if visitors may be in several tests on different pages."
      },
      {
        "type": "TEXT",
        "name": "winner",
        "displayName": "Roll out a winner (optional)",
        "simpleValueType": true,
        "help": "Enter a variant ID (or a for the original) to send everyone there. Reporting stops."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagMode",
        "paramValue": "loader",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "ga4Group",
    "displayName": "GA4 audiences",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "LABEL",
        "name": "ga4Intro",
        "displayName": "Each version of the page gets its own GA4 audience. The names below are sent to GA4 with every visit, so they must match the audiences you create in GA4 exactly. Leave a box empty to use the default name shown in grey."
      },
      {
        "type": "TEXT",
        "name": "controlAudience",
        "displayName": "Control (original page) audience name",
        "simpleValueType": true,
        "valueHint": "Control - <test name>",
        "help": "Default: Control - followed by the Test name (or Test ID if no name), e.g. Control - Test 123."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "variantAudiences",
        "displayName": "Variant audience names (optional)",
        "help": "Add a row only to change a variant's audience name. Default: Variant - <test name>, or Variant B - <test name>, Variant C - … when there are several variants.",
        "simpleTableColumns": [
          {
            "defaultValue": "b",
            "displayName": "Variant ID",
            "name": "id",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Audience name",
            "name": "audience",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Change a variant's audience name"
      },
      {
        "type": "LABEL",
        "name": "ga4Steps0",
        "displayName": "Tip: in GTM Preview, open the browser console to see the exact audience names for this test."
      },
      {
        "type": "LABEL",
        "name": "ga4Steps1",
        "displayName": "How to create the audiences in Google Analytics (do this before the test goes live; audiences only collect visitors from the day they are created):"
      },
      {
        "type": "LABEL",
        "name": "ga4Steps2",
        "displayName": "1. One time only: GA4 > Admin > Custom definitions > Create custom dimension. Name: mgx_variant_name, Scope: Event, Event parameter: mgx_variant_name. Save."
      },
      {
        "type": "LABEL",
        "name": "ga4Steps3",
        "displayName": "2. GA4 > Admin > Audiences > New audience > Create a custom audience."
      },
      {
        "type": "LABEL",
        "name": "ga4Steps4",
        "displayName": "3. Name the audience exactly as above, e.g. Control - Test 123."
      },
      {
        "type": "LABEL",
        "name": "ga4Steps5",
        "displayName": "4. Add new condition > choose the event experience_impression > Add parameter > mgx_variant_name > exactly matches > type the same audience name."
      },
      {
        "type": "LABEL",
        "name": "ga4Steps6",
        "displayName": "5. Set Membership duration if you like (default 30 days), then Save. Repeat for each variant."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagMode",
        "paramValue": "loader",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "targetingGroup",
    "displayName": "Who enters the test (optional)",
    "groupStyle": "ZIPPY_CLOSED",
    "help": "These only decide who joins. Visitors already in the test keep their variant. Use the All Pages trigger for this tag rather than narrow GTM triggers, so returning visitors and variant pages are always covered.",
    "subParams": [
      {
        "type": "LABEL",
        "name": "deviceLabel",
        "displayName": "Devices (leave all ticked for everyone)"
      },
      {
        "type": "CHECKBOX",
        "name": "deviceDesktop",
        "checkboxText": "Desktop",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "CHECKBOX",
        "name": "deviceMobile",
        "checkboxText": "Mobile",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "CHECKBOX",
        "name": "deviceTablet",
        "checkboxText": "Tablet",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "utm",
        "displayName": "UTM parameters must equal",
        "simpleTableColumns": [
          {
            "defaultValue": "utm_source",
            "displayName": "Parameter",
            "name": "param",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "utm_source",
                "displayValue": "utm_source"
              },
              {
                "value": "utm_medium",
                "displayValue": "utm_medium"
              },
              {
                "value": "utm_campaign",
                "displayValue": "utm_campaign"
              },
              {
                "value": "utm_term",
                "displayValue": "utm_term"
              },
              {
                "value": "utm_content",
                "displayValue": "utm_content"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add UTM rule"
      },
      {
        "type": "TEXT",
        "name": "referrerContains",
        "displayName": "Referrer contains",
        "simpleValueType": true,
        "help": "For example google."
      },
      {
        "type": "TEXT",
        "name": "queryParam",
        "displayName": "Query parameter is present",
        "simpleValueType": true,
        "help": "For example promo"
      },
      {
        "type": "TEXT",
        "name": "queryValue",
        "displayName": "… and equals (optional)",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "cookieName",
        "displayName": "Cookie is present",
        "simpleValueType": true,
        "help": "For example member"
      },
      {
        "type": "TEXT",
        "name": "cookieValue",
        "displayName": "… and equals (optional)",
        "simpleValueType": true
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagMode",
        "paramValue": "loader",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "visitGroup",
    "displayName": "Visit data (optional)",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "LABEL",
        "name": "visitIntro",
        "displayName": "For each test visit, Magicalytics records the page and referrer URLs, page title, test and variant, new or returning, screen size, language, time zone, device, browser, operating system and approximate location (city level). IP addresses are not stored."
      },
      {
        "type": "CHECKBOX",
        "name": "sendGaIds",
        "checkboxText": "Also record the GA4 client ID and session ID",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Lets you join Magicalytics visits to GA4 data. These IDs count as personal data in some regions, so check your privacy policy and consent setup before turning this on."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "customValues",
        "displayName": "Custom values to record",
        "help": "Optional name and value pairs stored with each visit. Values can be GTM variables, e.g. {{Page Type}}. Don't add names, emails or other personal details.",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Name",
            "name": "name",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^[A-Za-z0-9_]{1,50}$"
                ]
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add value"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagMode",
        "paramValue": "loader",
        "type": "NOT_EQUALS"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// Magicalytics GTM template (Apache 2.0). Thin loader only: it passes this
// tag's test settings to the Magicalytics script and loads that script.
const injectScript = require('injectScript');
const createQueue = require('createQueue');
const getCookieValues = require('getCookieValues');
const encodeUriComponent = require('encodeUriComponent');
const makeNumber = require('makeNumber');
const getType = require('getType');
const JSON = require('JSON');
const logToConsole = require('logToConsole');
const getContainerVersion = require('getContainerVersion');
const copyFromWindow = require('copyFromWindow');

// 1. After a test redirect, give GA4 the visitor's original referrer as early as possible.
const pending = getCookieValues('_mgx_p')[0];
const pendingData = pending ? JSON.parse(pending) : undefined;
if (pendingData && getType(pendingData.r) === 'string') {
  createQueue('dataLayer')({ mgx_referrer: pendingData.r });
}

// 2. Build this tag's test settings.
// GA4 audience names (also sent as mgx_variant_name): typed in the "GA4 audiences" section, or by
// default "Control - <test name>" and "Variant - <test name>" ("Variant B - …" with several variants).
const label = data.testName || data.testId;
const audienceRows = getType(data.variantAudiences) === 'array' ? data.variantAudiences : [];
const audienceFor = {};
for (let i = 0; i < audienceRows.length; i++) {
  if (audienceRows[i].id && audienceRows[i].audience) audienceFor[audienceRows[i].id] = audienceRows[i].audience;
}
const rows = getType(data.variants) === 'array' ? data.variants : [];
const filled = [];
for (let i = 0; i < rows.length; i++) {
  if (rows[i].id && rows[i].url) filled.push(rows[i]);
}
const variants = [{ id: 'a', name: data.controlAudience || 'Control - ' + label, weight: makeNumber(data.originalWeight || 50) }];
for (let i = 0; i < filled.length; i++) {
  const row = filled[i];
  const prefix = filled.length > 1 ? 'Variant ' + row.id.toUpperCase() : 'Variant';
  variants.push({ id: row.id, name: audienceFor[row.id] || prefix + ' - ' + label, url: row.url, weight: makeNumber(row.weight || 0) });
}

// In GTM Preview, list the exact audience names to create in GA4 (browser console).
const isLoader = data.tagMode === 'loader';
const names = [];
for (let i = 0; i < variants.length; i++) names.push(variants[i].name);
if (!isLoader && data.testStatus === 'ended') logToConsole('Magicalytics test "' + label + '" is marked Ended: everyone sees the original page and its visitors are released.');
else if (!isLoader) logToConsole('Magicalytics test "' + label + '". Create these GA4 audiences (event experience_impression, mgx_variant_name exactly matches): ' + names.join(' | '));

const test = {
  id: data.testId,
  name: label,
  url: { type: data.matchType, value: data.matchValue },
  variants: variants,
  traffic: makeNumber(data.traffic || 100),
};
if (data.winner) test.winner = data.winner;
if (data.exclusive) test.exclusive = true;
if (data.testStatus === 'ended') test.status = 'stopped';
if (data.endDate) test.end = data.endDate + 'T00:00:00Z';
if (data.sendGaIds) test.ga = true;
const customRows = getType(data.customValues) === 'array' ? data.customValues : [];
if (customRows.length) {
  test.custom = {};
  for (let k = 0; k < customRows.length; k++) {
    if (customRows[k].name) test.custom[customRows[k].name] = customRows[k].value;
  }
}
// In GTM Preview the Magicalytics script prints plan, subscription end date and test decisions to the console.
const container = getContainerVersion();
if (container && (container.previewMode || container.debugMode)) test.debug = true;

const targeting = {};
let hasTargeting = false;
const devices = [];
if (data.deviceDesktop) devices.push('desktop');
if (data.deviceMobile) devices.push('mobile');
if (data.deviceTablet) devices.push('tablet');
if (devices.length && devices.length < 3) {
  targeting.device = devices;
  hasTargeting = true;
}
const utmRows = getType(data.utm) === 'array' ? data.utm : [];
if (utmRows.length) {
  targeting.utm = {};
  for (let j = 0; j < utmRows.length; j++) targeting.utm[utmRows[j].param] = utmRows[j].value;
  hasTargeting = true;
}
if (data.referrerContains) {
  targeting.referrer = { type: 'contains', value: data.referrerContains };
  hasTargeting = true;
}
if (data.queryParam) {
  targeting.query = {};
  targeting.query[data.queryParam] = data.queryValue || '';
  hasTargeting = true;
}
if (data.cookieName) {
  targeting.cookie = { name: data.cookieName, value: data.cookieValue || '' };
  hasTargeting = true;
}
if (hasTargeting) test.targeting = targeting;

// Finished tests: visitors' assignments to these test IDs are cleared, so Exclusive tests release them.
const finished = [];
const finishedParts = (data.finishedTests || '').split(',');
for (let f = 0; f < finishedParts.length; f++) {
  const fid = finishedParts[f].trim();
  if (fid) finished.push(fid);
}
if (finished.length) createQueue('_mgx')({ finished: finished });

// "Loader" mode only loads the script (used as the Google tag's setup tag); test tags push their settings.
if (!isLoader && data.testId && data.matchValue && variants.length > 1) createQueue('_mgx')(test);

// 3. Load the Magicalytics script. It checks the license key and this site's
// domain, then runs the test. If anything fails, visitors see the original page.
// The script server is fixed here (it must match the injectScript permission below); the old
// "Script server" field is hidden and ignored.
const host = 'https://cdn.magicalytics.ai';
// Every run reports exactly one result. "Failure" means only one thing: the visitor is being sent to a
// variant. With the Google tag sequenced after the Loader and "Don't fire Google tag if … fails" ticked,
// that holds back the page_view for the page being left. If the script can't load (e.g. an ad blocker),
// the tag reports success, so the Google tag still fires as normal.
const onLoaded = function () {
  if (copyFromWindow('__mgxRedirecting') === true) {
    data.gtmOnFailure();
    return;
  }
  data.gtmOnSuccess();
};
const onLoadError = function () {
  logToConsole('Magicalytics: the script could not load, so visitors see the original page (check ad blockers).');
  data.gtmOnSuccess();
};
injectScript(host + '/s/' + encodeUriComponent(data.licenseKey) + '.js', onLoaded, onLoadError, 'mgx');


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
                "string": "https://cdn.magicalytics.ai/s/*"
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
                    "string": "_mgx"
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
              },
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
                    "string": "dataLayer"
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
              },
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
                    "string": "__mgxRedirecting"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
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
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "cookieNames",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "_mgx_p"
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
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_container_data",
        "versionId": "1"
      },
      "param": []
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Loads the script with the license key and pushes the test
  code: |-
    const pushed = {};
    mock('createQueue', (name) => (obj) => { pushed[name] = obj; });
    mock('getCookieValues', () => []);
    runCode(mockData);
    assertApi('injectScript').wasCalled();
    assertThat(pushed._mgx.id).isEqualTo('home');
    assertThat(pushed._mgx.variants.length).isEqualTo(2);
    assertThat(pushed._mgx.targeting).isUndefined();
    assertThat(pushed.dataLayer).isUndefined();
    assertApi('gtmOnSuccess').wasCalled();
- name: Passes the original referrer after a redirect
  code: |-
    const pushed = {};
    mock('createQueue', (name) => (obj) => { pushed[name] = obj; });
    mock('getCookieValues', () => ['{"t":"home","v":"b","r":"https://www.google.com/"}']);
    runCode(mockData);
    assertThat(pushed.dataLayer.mgx_referrer).isEqualTo('https://www.google.com/');
- name: Adds targeting when set
  code: |-
    const pushed = {};
    mock('createQueue', (name) => (obj) => { pushed[name] = obj; });
    mock('getCookieValues', () => []);
    mockData.deviceDesktop = false;
    mockData.utm = [{param: 'utm_source', value: 'google'}];
    runCode(mockData);
    assertThat(pushed._mgx.targeting.device).isEqualTo(['mobile', 'tablet']);
    assertThat(pushed._mgx.targeting.utm.utm_source).isEqualTo('google');
- name: Reports failure while sending the visitor to a variant
  code: |-
    mock('getCookieValues', () => []);
    mock('copyFromWindow', () => true);
    runCode(mockData);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Reports success when the script cannot load
  code: |-
    mock('getCookieValues', () => []);
    mock('injectScript', (url, onSuccess, onFailure) => onFailure());
    runCode(mockData);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
setup: |-
  mock('injectScript', (url, onSuccess) => { onSuccess(); });
  const mockData = {
    licenseKey: 'demo_starter_key',
    testId: 'home',
    matchType: 'equals',
    matchValue: '/',
    originalWeight: '50',
    variants: [{id: 'b', url: '/home-b', weight: '50'}],
    traffic: '100',
    deviceDesktop: true,
    deviceMobile: true,
    deviceTablet: true
  };


___NOTES___

Thin loader for Magicalytics. All test logic runs in the Magicalytics script, which is served only for valid license keys on registered domains.
