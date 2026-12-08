---
name: edit-launch-page
description: Change an existing Launchgate landing page and republish it at the same URL. Use when the user wants to edit, restyle, fix, rewrite or update copy on a page they already published.
---

# Edit and republish a launch page

## Steps

1. **Find the site.** Call `list_sites`. Match by name, subdomain or URL. If more than one could match, ask which one and list them by name and URL. If none exist, offer to build one with `build-launch-page`.
2. **Get the current HTML** with `get_site`. Always start from this HTML, not from memory or an earlier draft. The page may have been changed elsewhere.
3. **Make only the requested change.** Keep everything else as it is, including:
   - the signup form's endpoint URL, the `Content-Type: application/json` header, the honeypot input named `website`, and the `role="status"` message element.
   If the user asks to change which waitlist the form posts to, call `get_signup_form` for the new project and replace the form.
4. **Re-check** the quality bar from `build-launch-page` for the parts you touched (mobile width, contrast, no fake social proof).
5. **Publish** with `publish_site`, passing the same `siteId` and the full updated HTML. Pass `projectId` if the page has a linked waitlist. Don't pass `subdomain`; it's ignored for existing sites.
6. **Reply** with the URL and a short summary of what changed. Mention that changes go live within about a minute, and report any warnings.

## Don't

- Don't create a new site when the user meant to edit an existing one.
- Don't rewrite sections the user didn't ask about.
