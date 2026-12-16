# Bill C-22 in short

**English** | [简体中文](README.zh.md)

A short, sourced brief on Canada's Bill C-22, the *Lawful Access Act, 2026*. It starts from two X posts and checks them against the records of Parliament.

**Status on 2026-12-16:** passed by both chambers, [awaiting royal assent](https://www.parl.ca/legisinfo/en/bill/45-1/c-22). It is not law yet.

## The two posts

> The controversial Bill C-22 has passed the Senate and awaits royal assent.
>
> In 180 days, providers must start storing up to 6 months of metadata on users. In an age of AI powered cyberattacks, this puts a target on the backs of Canadians.
>
> Companies told senators they may leave.

[Build Canada, 2026-12-15](https://x.com/buildcanada/status/2132897896316194874)

> It's a huge embarrassment for Canada to be so shortsighted

[Tobi Lütke, CEO of Shopify, 2026-12-16 UTC](https://x.com/tobi/status/2133038061227503659), quoting the post above

## What the bill does

**Part 1: police and CSIS access to data**

- Police can demand that a telecom provider confirm whether it serves a person, account or identifier. This needs reasonable grounds to suspect an offence, but no judge.
- A judge or justice can order any person who provides services to the public to produce subscriber information, such as name, address, email, account numbers and device identifiers. The test is also reasonable grounds to suspect.

**Part 2: duties on electronic service providers** (the *Supporting Authorized Access to Information Act*)

- Cabinet can make regulations that require "core providers" to build access capabilities and to keep categories of metadata for up to six months.
- The Minister of Public Safety can put the same duties on any electronic service provider by order. An order lasts two years at most and needs the Intelligence Commissioner's approval.
- A provider must not disclose an order unless the Act, the order or the Minister permits it.
- The maximum penalty per violation is $50,000 for an individual and $250,000 for any other person.

**Limits in Part 2**

- Retention rules cannot require data that reveals message content, web browsing history or social media activities.
- Part 2 does not itself give access to personal information. That needs a separate legal authority.
- A provider does not have to decrypt data that a user encrypted, unless the provider supplied the encryption and holds the means to decrypt it.
- A provider does not have to comply where that would introduce a "systemic vulnerability". The definition excludes risks that relate only to people who are already under a warrant or similar authority.

## Checking the claims

| Claim by Build Canada | Result | What the record says |
| --- | --- | --- |
| The bill passed the Senate and awaits royal assent | Correct | The Senate accepted the House's reply on December 14. |
| "In 180 days, providers must start storing" metadata | **Not what the text says** | The 180-day start applies to Part 1 (clause 40). Metadata retention is in Part 2, which starts on a day that cabinet chooses (clause 47). It then needs a regulation or a ministerial order. The list of core providers is still empty in the House-passed text. |
| Up to 6 months of metadata | Correct as a maximum | See section 5(2)(d) of the new Act. |
| Providers can no longer be ordered to install surveillance tools | Mostly correct | "Installation" was removed from section 5(2)(b). The power over the "use, operation, management" of devices stays. |
| The annual report to Parliament was struck | Correct, but narrow | The struck report covered subscriber-information orders. A separate yearly public report on ministerial orders stays (section 49). |
| Companies said they may leave | Supported for Signal | [Michael Geist](https://www.michaelgeist.ca/2026/12/i-obviously-believe-it-can-senate-passes-bill-c-22-after-rejecting-an-encryption-safeguard-as-both-unnecessary-and-harmful-to-lawful-access/) reports that Signal told both committees it would leave rather than compromise its service. We did not check the other companies separately. |

## What happened to the Senate's changes

| Change | Result |
| --- | --- |
| Remove the power to require *installation* of devices | Kept |
| Advisory committee, which the Minister must consult on an order if the provider asks | Kept |
| "Systemic vulnerability" also covers data being *altered*, and no longer refers to international technical standards | Kept |
| Subscriber-information orders must specify the information sought | Kept |
| Minister must weigh the public interest in disclosing an order | Kept |
| State that circumventing or weakening electronic protections creates a systemic vulnerability, if it creates a credible risk | Rejected |
| *Each obligation* must be necessary and proportionate | Replaced. A ministerial *order as a whole* must meet the test. Regulations get no such explicit test. |
| Yearly report on subscriber-information orders | Rejected |

## The two sides

**Supporters** say that investigations stall when providers cannot answer a court order or when the data is already gone. They also say that Part 2 gives no new access by itself.

**Critics** say that stored metadata is a target for attackers, that secret orders damage trust, and that the costs push companies out of Canada. The Senate committee supported modernizing lawful access, but it also recorded "significant concerns" about privacy, cybersecurity and competitiveness.

## Timeline (2026)

| Date | Event |
| --- | --- |
| March 12 | Introduced in the House of Commons |
| June 18 | Passed by the House, with amendments |
| November 26 | Senate committee reports the bill with 11 amendments |
| December 3 | Passed by the Senate, 58 to 6, with 3 abstentions |
| December 9 | House accepts eight amendments and rejects or changes the others |
| December 14 | Senate does not insist on its amendments |
| Next | Royal assent. Part 1 starts 180 days later, except clause 39. Part 2 starts by cabinet order. |

## Sources

- [LEGISinfo: Bill C-22](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)
- [Bill text as passed by the House, June 18](https://www.parl.ca/DocumentViewer/en/45-1/bill/C-22/third-reading). This text does not include the later Senate changes.
- [Senate committee report with the amendment text, November 26](https://sencanada.ca/en/content/sen/chamber/451/journals/107jr_2026-11-26-e)
- [Senate Journals, December 14](https://sencanada.ca/en/content/sen/chamber/451/journals/114jr_2026-12-14-e), with the House's reply
- [Senate Debates, December 14](https://sencanada.ca/en/content/sen/chamber/451/debates/114db_2026-12-14-e)
- [Ceiba Law: what the bill means for technology companies](https://ceiba.law/insights/bill-c-22-senate-committee-amendments-tech-industry)

## Images from the post

The images are © Build Canada and are kept here for reference. They are stored with Git LFS, so run `git lfs install` before you clone.

<p>
<img src="assets/build-canada/1.jpg" width="24%" alt="Build Canada: Bill C-22 has passed the Senate and now awaits royal assent">
<img src="assets/build-canada/2.jpg" width="24%" alt="Build Canada: what Bill C-22 does">
<img src="assets/build-canada/3.jpg" width="24%" alt="Build Canada: Senate changes that were kept and struck">
<img src="assets/build-canada/4.jpg" width="24%" alt="Build Canada: quotes from Windscribe, Signal and Meta">
</p>

This is a summary, not legal advice.
