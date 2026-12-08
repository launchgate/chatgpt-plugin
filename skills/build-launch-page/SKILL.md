---
name: build-launch-page
description: Build and publish a new waitlist landing page on Launchgate. Use when the user wants a landing page, launch page, coming-soon page or waitlist page for a product or idea, or wants one hosted at a live URL.
---

# Build and publish a launch page

The result is a live URL serving one self-contained HTML page whose email form adds people to a Launchgate waitlist.

## Inputs

Need: product name and a one-line description of what it does and who it's for.
Nice to have: tone or visual direction, brand colours, headline ideas, button text, subdomain.

If the product name or what it does is missing, ask once in a single question. Don't ask about anything else; choose sensible defaults and say what you chose.

## Steps

1. **Waitlist.** Call `list_projects`. Reuse a project whose name matches the product. Otherwise call `create_project` with the product name and a short description. If it fails on a plan limit, tell the user and offer to reuse an existing project instead.
2. **Form.** Call `get_signup_form` with the `projectId` and `format: "fetch"`. Pass `buttonLabel` or `successMessage` if the user gave them. Read the returned contract.
3. **Write the page.** See the rules below. Build it around the form's markup and script. Restyle freely, but keep:
   - the endpoint URL,
   - the `Content-Type: application/json` header on the fetch,
   - the hidden, empty honeypot input named `website`,
   - an element with `role="status"` for the success/error message.
4. **Check** the page against the quality bar below before publishing. Fix anything that fails.
5. **Publish.** Call `publish_site` with `html`, `name` (the product name), `projectId`, and `subdomain` if the user asked for one. Leave out `siteId` (it's a new site).
6. **Reply** with the live URL first, then one line on the design choices, then any warnings `publish_site` returned. Suggest submitting a test email and offer to check it arrived (`check-waitlist`).

## Page rules (hosting)

- One HTML file starting with `<!DOCTYPE html>`. Inline all CSS and JS.
- Images and fonts must be absolute `https://` URLs or small `data:` URIs. Relative paths 404.
- Don't use external frameworks that need a build step.
- Include `<meta name="viewport" content="width=device-width, initial-scale=1">`, a `<title>` and a meta description.

## Quality bar

- The email form is the primary action, visible without scrolling on mobile.
- Works at 375px wide with no horizontal scroll.
- Copy is specific to this product: a concrete headline, what it does, who it's for. No lorem ipsum, no generic "Revolutionize your workflow".
- Visible focus states, labelled input (a visually hidden `<label>` is fine), text contrast at least 4.5:1.
- Animation respects `prefers-reduced-motion`.
- Honest: no fake signup counts, testimonials, logos, scarcity or countdown timers. If the user asks for these, explain why not and offer an honest alternative (for example, showing a real count later).
- HTML-escape any user-provided text you insert.

## Don't

- Don't publish over an existing site from this skill; use `edit-launch-page` for that.
- Don't invent a URL. Only report the `url` that `publish_site` returned.
