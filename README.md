# Magic A/B by Magicalytics

Google Tag Manager tag template for [Magic A/B](https://magicalytics.ai/). Simple split-URL A/B tests that send visitors to the original or a variant page and report to GA4.

**A Magicalytics license key is required.** Start a free trial at [magicalytics.ai](https://magicalytics.ai/).

## Install
In Google Tag Manager, open **Templates → Tag Templates → Search Gallery**, search for **Magic A/B by Magicalytics** and add it.
Full setup guide: <https://magicalytics.ai/guides/magic-ab>

## How it works
This template is a thin loader. It reads the tag's settings and loads one script from `https://cdn.magicalytics.ai`,
which checks the license key and the website before doing anything. If the key or website isn't valid,
nothing happens and the page behaves as normal.

## Support
Questions: support@magicalytics.ai. Please don't post license keys in issues.

## License
The template is licensed under the Apache License 2.0. The Magicalytics service it loads is proprietary.
"Magicalytics", "Magic A/B" and "Magic Geo" are names of Magicalytics LLC.
