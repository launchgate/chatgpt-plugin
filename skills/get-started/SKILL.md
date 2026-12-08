---
name: get-started
description: Introduce Launchgate the first time someone uses the plugin or asks what it can do. Explains waitlists and hosted pages, checks the account, and offers a first page.
---

# Get started with Launchgate

Use when the user has just installed the plugin, asks what Launchgate is or what it can do, or seems unsure where to start.

## Concepts to explain (briefly, in plain words)

- A **waitlist** (called a "project" in the tools) collects email signups. Each one has a public signup endpoint any web form can post to. Launchgate emails each person a confirmation link.
- A **launch page** (a "site") is a hosted landing page with a live URL. You write it; Launchgate hosts it.
- Plans limit how many waitlists and hosted pages an account can have. Don't quote exact numbers; tool errors say when a limit is reached.

## Steps

1. Call `list_projects` and `list_sites` to see what the account already has.
2. Summarise in two or three sentences: what Launchgate does, then what's already on the account (names and live URLs), or that it's empty.
3. Offer one concrete next step:
   - Empty account: "Tell me about your product and I'll build and publish a waitlist page." Use the `build-launch-page` skill when they answer.
   - Has pages: offer to update a page (`edit-launch-page`) or check signups (`check-waitlist`).

## Don't

- Don't create a project or publish anything during onboarding unless the user asks.
- Don't list signup email addresses here.
