# Rewuu Feedback Forms - Google Tag Manager template

Rewuu builds AI customer feedback software. Rewuu Feedback Forms is a Google Tag Manager
tag template that adds your Rewuu feedback form to your pages and sends a dataLayer event
when a visitor opens the form.

## Setup

1. In Google Tag Manager, open **Templates** -> **Tag Templates** and add **Rewuu Feedback Forms**
   from the Community Template Gallery.
2. Go to **Tags** -> **New** and choose **Rewuu Feedback Forms** as the tag type.
3. Paste the public link of your Rewuu feedback form, for example
   `https://rewuu.com/f/your-form-id`.
4. Under **Show as**, choose **Button (floating)** for a button in the corner of the page, or
   **Inline button** to add the button in the page flow.
5. Keep the default event name `rewuu_feedback_open` or enter your own.
6. Add a trigger (for example **All Pages**), save the tag and publish the container.

## How it works

The tag adds a **Give feedback** button to the page. When a visitor clicks it, the button opens
the feedback form link in a new tab and pushes an event to the dataLayer:

```json
{
  "event": "rewuu_feedback_open",
  "rewuu_feedback_form": "https://rewuu.com/f/your-form-id"
}
```

Use a **Custom Event** trigger on `rewuu_feedback_open` to fire other tags when a visitor opens
the form.

The tag opens your Rewuu feedback form link in a new tab.

## Support

- Website: https://rewuu.com
- Documentation: https://rewuu.com/integrations

## License

Apache License 2.0. See [LICENSE](LICENSE).

Rewuu Feedback Forms is not affiliated with or endorsed by Google.
