# Keeping Community open and selling Pro

[Planning index](../README.md) · [Edition boundaries](Editions.md)

**Selected route.** Keep this repository MIT. Validate the free workflow first, then offer a separate, proprietary Pro plugin through Roblox’s Creator Store as a one-time purchase. Desktop and Cloud are future options with independent release decisions.

Seller eligibility and Stripe onboarding remain unverified. The product direction authorizes planning only. Pricing, license terms and store submissions need separate launch decisions.

## What can be exclusive

| Material | Treatment |
| --- | --- |
| Community source, contributions, readers and runtime | MIT allows others to use, modify, redistribute and sell copies subject to its notice requirement. Preserve the copyright and permission text in substantial copies and distributions. |
| Original Pro editor modules, worker and authored content | Keep source and release access separate. Record the author and rights for each input. Obtain the necessary rights from every collaborator. Define permitted customer uses consistent with the sales channel. |
| Shared interfaces and exported data | Publish the format and compatibility tests. Avoid confidential material in examples. Include licenses for any bundled libraries. |
| Customer projects | Leave creators in control of their data and assets. Spell out commercial game use, team handoff and any third-party restrictions. Exported games must continue working independently. |

A private repository controls access to the source under development. It does not undo existing MIT permissions or guarantee exclusive ownership of an idea. A public pull request normally carries the repository license under GitHub’s terms unless a separate agreement applies. Keep an attribution record and avoid claiming exclusive ownership of contributor code. [Repository license](../../LICENSE) · [MIT text](https://opensource.org/license/mit) · [GitHub terms, section D.6](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service)

For each future paid contribution, document whether the seller authored it, obtained an assignment or received a license broad enough for the distribution channel. Resolve employment, contractor and local-law questions before accepting private work. US copyright guidance distinguishes program expression from ideas and distinguishes ownership from possession of a copy. Applicability depends on jurisdiction. [Computer programs](https://www.copyright.gov/register/tx-programs.html) · [Ownership and transfer](https://www.copyright.gov/title17/92chap2.html)

## Proposed package boundary

1. **Public repository.** Community editors, runtimes, sample documents, adapters and test fixtures. Publish a versioned release manifest and a list of notices.
2. **Private authoring repository.** Pin a public release, implement a distinct paid operation, track dependencies and license provenance, and build in separate CI. Keep source maps, private fixtures, credentials and unreleased artifacts out of public jobs.
3. **Distribution artifact.** Bundle permitted dependencies, applicable MIT notices and customer documentation. The paid package can read Community documents directly. Give it a distinct package ID and avoid registering duplicate commands when both editions are present.
4. **Customer output.** Export ordinary clips, instances, data and the public playback runtime. Verify a fresh Community-only machine can continue editing. Never require a paid plugin in a live server.

**Example first candidate.** OpenAnimator Pro could take 30 Community clips, map them to three rigs, rank possible problems and save corrected copies for review. The customer buys the batch operation. Community keeps the same single-clip editor and native export. Start with a single product to measure maintenance and support burden before committing to eleven paid editions.

## Protecting paid work

| Boundary | What it protects | Practical limit |
| --- | --- | --- |
| Private source and build jobs | Unreleased code, development history and internal materials | A delivered plugin can be inspected. |
| Creator Store listing | Acquisition through the official seller and a clear support channel | Roblox explicitly says asset privacy provides no DRM. A local entitlement check cannot keep shipped Luau secret. |
| Optional compiled Desktop worker | Packaging and local compute outside Studio | Native binaries can also be inspected. Choose this route for performance or filesystem integration. |
| Optional Cloud service | A proprietary operation that runs solely on a controlled server | Requires ongoing availability, authorization checks per job, data handling and support. |

For suspected copying, preserve the original release, dates, source history, relevant contributor agreements and the disputed listing. Identify exactly which original Pro material was copied. Respect authorized MIT redistribution. Use Rights Manager for substantiated Roblox claims. [Creator Store FAQ](https://create.roblox.com/docs/production/creator-store)

## Sales routes and constraints

### A. Paid Studio plugin through the Creator Store

Check [Seller Onboarding](https://create.roblox.com/settings/eligibility/priced-assets) on the intended individual account. Confirm age or ID verification, account standing, two-step verification, supported region and completed Stripe setup. Sellers aged 13–17 need the required guardian participation. Confirm the dashboard actually permits USD pricing before committing to a date. Account verification alone covers only part of this process.

Roblox documents USD plugin sales through a qualified seller account with Stripe onboarding. At research time the documented plugin range was $4.99 to $249.99. Eligibility includes age or guardian requirements, supported regions, two-step verification and asset ownership. The documentation currently requires individual ownership for sale and excludes group-owned assets. Verify the intended seller and ownership before publishing. [Creator Store requirements and pricing](https://create.roblox.com/docs/production/creator-store)

Use a separate paid listing with a precise description of what the buyer receives. Process Creator Store purchases through its marketplace. Review the current terms for permitted licensing, support obligations, refunds, moderation and payout conditions before listing. Confirm that the proposed deliverable and included open-source components qualify. [Creator Store Terms](https://en.help.roblox.com/hc/en-us/articles/21308223046932-Creator-Store-Terms)

Ship a self-contained, readable plugin. Roblox restricts obfuscation and remote asset loading. Avoid remote code loaders, hidden activation scripts and dependencies on a private server for local editing. Assume customers can inspect distributed code. Use marketplace distribution, documented rights, maintenance and customer support as the business model. [Creator Store safety rules](https://create.roblox.com/docs/production/creator-store)

### B. Optional desktop processing

Roblox documents plugin communication over localhost with separately distributed applications. Prototype explicit file exchange first. A later connection should be user-initiated, limited to approved operations and revocable. Keep the desktop application separately distributed. [Plugin HTTP guidance](https://create.roblox.com/docs/cloud-services/http-service)

For compute-heavy terrain jobs, a separate desktop product could read a user-exported recipe and produce ordinary data files. Verify distribution, permitted integration, code signing, platform policies and local tax and refund obligations independently. Offer a manual file workflow first. Exclude external payment prompts from Studio until the specific route has been cleared.

### C. Optional managed services

Evaluate collaboration, shared trace history and scheduled operations after learning real storage and support costs. Keep genuinely hosted computation on the service. Enforce access on the service, use scoped authorization, minimize uploaded data, offer deletion and export, and define a read-only exit period. Start with synthetic data. Keep production player records out of the first pilot.

## Price experiments

Use USD 19.99 for OpenAnimator Pro and USD 14.99 for OpenDesigner Pro as initial interview anchors. Test the latter against a standalone design-pack upgrade workflow. If its value comes entirely from hosting, revisit the product before listing. Set final prices only after testing demand.

| Hypothesis | Pilot | Stop condition |
| --- | --- | --- |
| One-time authoring upgrade | Interview teams at $19.99 and $29.99 for OpenAnimator batch processing. Show the exact same task and output. | Customers need a missing basic editor feature to see value. Move that work into Community. |
| Team operations | Ask for a paid pilot only after measuring recurring storage, compute, support and compliance costs. | Expected monthly receipts fail to cover variable costs and a support reserve. |
| Suite bundle | Defer until two products independently show repeat use and the chosen channel supports the proposed offer. | Bundling makes restoration or updates depend on the paid tier. |

Track net receipts after actual deductions and refunds. Divide fixed launch cost by net receipts per sale less per-sale support cost to estimate break-even units, rounding up. A zero or negative margin means the plan needs revision.

## Name and release decision

OpenBlox is the current repository identity. An earlier unrelated project also used the name. Roblox expressly restricts similar names in game titles and separately restricts commercial use of its marks and similar names. The game-title rule alone does not determine plugin naming. Review the suite name, each paid product name, artwork and intended markets before commercial launch. Prefer a cleared independent seller brand and original artwork if the name is uncertain. [Earlier GitHub project](https://github.com/rollerozxa/OpenBlox) · [Roblox brand guidelines](https://en.help.roblox.com/hc/en-us/articles/115001708126-Roblox-Name-and-Logo-Guidelines)

Record a launch decision with the seller, jurisdiction, rights inventory, current policy links, channel, refund terms, support period, price, offline test and fallback plan. Resolve any conflict with the marketplace terms before taking payment.
