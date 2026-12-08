---
name: check-waitlist
description: Report how a Launchgate waitlist is doing, such as signup totals, confirmed versus unconfirmed emails and recent signups, or confirm a test signup arrived. Use when the user asks about signups, subscribers or waitlist numbers.
---

# Check a waitlist

## Steps

1. **Find the project.** Call `list_projects`. Match it to the product the user named. If several could match, ask which one. Each project includes `signupCount` and `verifiedCount`, which is often enough to answer.
2. **Answer count questions** from `signupCount` and `verifiedCount`. Unconfirmed = total − verified. "Verified" means the person clicked the confirmation link Launchgate emailed them.
3. **For recent activity or a test signup**, call `list_signups` with the `projectId`. Use `status` (`all`, `verified`, `unverified`) and a small `limit` (25 by default). Signups come back newest first with `createdAt`.
   - For "this week" or other time ranges, count the signups whose `createdAt` falls in the range. If `total` is greater than what you fetched, raise `limit` (max 200) or say the count is a lower bound.
   - To confirm a test signup, look for the user's test address in the latest few.
4. **Reply** with the numbers first, then one line of context (for example, the share confirmed).

## Privacy

- `list_signups` returns real email addresses. Only show them if the user asks for the list. Otherwise report counts.
- Never paste addresses into a page, file or other tool unless the user explicitly asks.

## Don't

- Don't estimate or extrapolate numbers that aren't in tool results.
- Don't call `list_signups` when the counts on the project already answer the question.
