# Bill C-22 in short

**English** | [Español](README.es.md) | [Français](README.fr.md) | [繁體中文](README.zh-Hant.md) | [简体中文](README.zh.md)

A short, sourced brief on Canada's Bill C-22, the *Lawful Access Act, 2026*. It starts from two X posts and checks them against the records of Parliament. It also has a [Lean 4 model](#the-lean-model) of the bill and of the constitutional tests that a court would apply.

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
- A provider must not disclose an order, its content, or the Minister's invitation to comment on it, unless the Act, the order, the Minister or the *Canada Evidence Act* permits it. This has no end date.
- The usual maximum administrative penalty is $50,000 for an individual and $250,000 for any other person. Some breaches, such as disclosing an order, can instead be prosecuted: fines go up to $100,000 and $500,000, for each day.

**Limits in Part 2**

- Retention rules cannot require data that reveals message content, web browsing history or social media activities.
- The retention and capability rules do not themselves let police or CSIS see personal information. That needs a separate legal authority. Inspectors who check compliance can examine a provider's electronic data (section 20).
- A provider does not have to decrypt data that a user encrypted, unless the provider supplied the encryption and holds the means to decrypt it.
- A provider does not have to comply where that would introduce a "systemic vulnerability". The definition excludes risks that relate only to people who are already under a warrant or similar authority.

## Checking the claims

| Claim by Build Canada | Result | What the record says |
| --- | --- | --- |
| The bill passed the Senate and awaits royal assent | Correct | The Senate accepted the House's reply on December 14. |
| "In 180 days, providers must start storing" metadata | **Not what the text says** | The 180-day start applies to Part 1 (clause 40). Metadata retention is in Part 2, which starts on a day that cabinet chooses (clause 47). It then needs a regulation or a ministerial order. The list of core providers is still empty in the House-passed text. |
| Up to 6 months of metadata | Correct as a maximum | See section 5(2)(d) of the new Act. |
| Providers can no longer be ordered to install surveillance tools | Mostly correct | The word "installation" was removed from section 5(2)(b). The power over the "use, operation, management" of devices stays, and so does the power to require technical capabilities. |
| The annual report to Parliament was struck | Correct, but narrow | The struck report covered subscriber-information orders and urgent seizures without an order. A separate yearly public report on ministerial orders stays (section 49). |
| Companies said they may leave | Supported for Signal | [Michael Geist](https://www.michaelgeist.ca/2026/12/i-obviously-believe-it-can-senate-passes-bill-c-22-after-rejecting-an-encryption-safeguard-as-both-unnecessary-and-harmful-to-lawful-access/) reports that Signal told both committees it would leave rather than compromise its service. We did not check the other companies separately. |

## What happened to the Senate's changes

| Change | Result |
| --- | --- |
| Remove the power to require *installation* of devices | Kept |
| Advisory committee, which the Minister must consult on an order if the provider asks | Kept |
| "Systemic vulnerability" also covers data being *altered*, and no longer refers to international technical standards | Kept |
| The forms for subscriber-information orders must specify the information sought, as the bill already required | Kept |
| Minister must weigh the public interest in disclosing an order | Kept |
| State that circumventing or weakening electronic protections creates a systemic vulnerability, if it creates a credible risk | Rejected |
| *Each obligation* must be necessary and proportionate | Replaced. A ministerial *order as a whole* must meet the test. Regulations get no such explicit test. |
| Yearly report on subscriber-information orders and urgent seizures | Rejected |

## Is it legal? Can it be challenged?

**Is it constitutional?** No court has decided. A law counts as valid until a court says otherwise. The biggest open question is whether forcing a *company* to store data is a search or seizure by the *state*. We found no Canadian appeal decision on that point.

**Can someone sue the federal government over it?** Yes, after royal assent. Section 52(1) of the *Constitution Act, 1982* says that a law that is inconsistent with the Constitution has no force or effect, to the extent of the inconsistency. A challenge to specific parts has a real chance. Striking down the whole law is much less likely.

### Which parts are most exposed

| Measure | Main argument against it | Main argument for it | Our view of the risk |
| --- | --- | --- | --- |
| Metadata retention | Section 8 of the *Charter* (unreasonable search or seizure): it can store data about people who are not suspected of anything, with no judge. In *Bykovets* (2024), the Court held that a police request for an IP address was a search. Extending that reasoning to retention is disputed. | A company stores the data, not the state. Police still need a separate legal power to get it. | Highest, if the rules are broad |
| Secrecy of orders | Section 2(b) (expression): the ban has no end date and covers even the invitation to comment. The government's [Charter Statement](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html) says that it engages this right. | Section 1 (reasonable limits): it protects police methods, and the Minister must weigh the public interest in disclosure. | Medium |
| Confirmation demands by police and CSIS | Section 8: no judge approves them first. The CSIS version has no express suspicion test. | They give one basic fact, and the provider can ask a judge to cancel them. | Medium |
| Urgent seizure of subscriber information | Section 8: there is no order from a judge, and the section does not require notice afterwards. | Courts have long accepted urgent searches, and the conditions for an order must exist. | Medium |
| Subscriber-information order | Section 8: suspicion is a lower test than the usual "reasonable grounds to believe". | A judge approves it, and courts have accepted the suspicion test for some searches. | Lower |
| Part 2 as a whole | Division of powers: it regulates local businesses, which is usually provincial. | Criminal law and telecommunications are federal. | Lower |

This ranking is an opinion, not a Lean result. The government's Charter Statement from April 2026 does not mention metadata or retention at all.

### Who can sue, where and when

- **Now:** nobody can ask a court to strike the bill down, because it is not law yet. The federal cabinet can ask the Supreme Court for an opinion, and a provincial cabinet can ask its own court of appeal.
- **After royal assent:** a person or company whose own rights are affected can sue the Attorney General of Canada, usually in a provincial superior court. A public interest group can also sue if the court grants it standing. A company cannot simply rely on the privacy rights of its customers.
- **The main obstacle is timing.** Retention has no regulation and no order yet, so the government can argue that a case is too early. The case gets stronger when a regulation or order exists.
- **After a regulation or order:** the Federal Court can review it. It can cancel one bad regulation or order while the law stays. For an order or decision, the usual deadline is 30 days after communication, subject to extension. Section 17 also requires a provider to give the Minister written notice with a copy of the notice of application at least 15 days before filing. Whether those rules cover a regulation is a separate question.
- **In a criminal case:** an accused person can challenge the power that produced the evidence. To have the evidence excluded, they must show a breach of their own rights.
- **Parliament's answer:** the bill does not use the notwithstanding clause (section 33). Parliament could use it later to keep the law working despite sections 2 or 8, for five years at a time.

We found no lawsuit as of December 16, 2026. OpenMedia told [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/) that it will "look to support a court challenge".

## The Lean model

[Lean](https://lean-lang.org) checks what follows from the stated assumptions. It cannot
predict a judgment. Install [elan](https://github.com/leanprover/elan) and run `lake build`.
Import `C22.Analysis` for the model. The package root still imports the earlier
`Constitution.lean` definitions. The analysis is independent of them.

All files below are in [C22](C22/).

| File | What it does |
| --- | --- |
| `Bill.lean` | Commencement, powers, provider duties, exceptions and sanctions |
| `Authorities.lean` | Citations, pinpoints, roles and source checks |
| `SectionEight.lean` | Information, proof, binding constraints and competing analogies |
| `Expression.lean` | Disclosure of an order, section 2(b) and justification under section 1 |
| `Federalism.lean` | Characterization, classification and ancillary powers |
| `OtherRights.lean` | Three section 7 defects and section 11 applicability |
| `Challenge.lean` | Standing, routes and timing |
| `Administrative.lean` | Review of retention regulations and orders |
| `Remedy.lean` | Constitutional grounds, sections 52(1), 24 and a possible future override |
| `Analysis.lean` | Timing proofs, retention outcomes and examples |
| `Audit.lean` | Checks theorem dependencies across the imported C22 modules |

### Reading the results

The bill supplies the safeguards. A `Record` says what each side proved for the particular
request or retention rule. Both sides can fail to prove their case. A `Decision` must satisfy
`Settled`, which constrains that record and the court's findings. Other tests compute results
directly. Contested analogies enter theorems as explicit assumptions.

For example, suppose a provider has to keep IP addresses. The challenger needs an argument
for privacy in stored data and a separate argument that compelled preservation amounts to
state intrusion. Under the *Reeves* analogy the purpose and loss of control matter. Under the
storage theory private custody and the need for separate access authority defeat intrusion.
The witnesses use the same six-month rule and facts. The proof of intrusion differs.

| Theorem | What follows |
| --- | --- |
| `post_claim_does_not_follow` | Part 1 starting on day 180 does not compel retention. |
| `retention_by_day_180_is_possible` | Cabinet could act in time for retention by then. |
| `expired_order_requires_nothing` | The expired order no longer requires storage. |
| `government_must_justify_iff` | Four powers put reasonableness on the government. |
| `warrantless` | For an established search without approval, missing Crown proof loses. |
| `subscriber_burden` | A challenger must prove the subscriber order unreasonable. |
| `binding_limits` | Either settled defect bars government proof of reasonableness. |
| `retention_turns_on_section_eight` | Four proof conditions decide if other grounds fail. |
| `reeves_infringement` | Both analogies and the stated findings give a section 8 limit. |
| `reeves_violation` | The section 8 claim wins if section 1 fails. |
| `one_path_to_win` | A declaration also requires a proper case against that measure. |
| `storage_no_search` | Private storage under the storage theory defeats a search claim. |
| `common_facts_conflict` | Both intrusion theories cannot hold on the example facts. |
| `premises_do_not_decide` | Each fits the settled rules. The retention outcomes differ. |
| `secrecy_turns_on_section_one` | For barred publication, section 1 decides the speech claim. |
| `different_proceedings` | Section 11 can cover prosecution alone on the stated findings. |
| `ancillary_retention` | The provincial characterization needs a scheme and integration. |
| `no_declaration_before_assent` | A declaration requires enactment. |
| `part_one_not_in_federal_court_review` | The Part 2 review route excludes Part 1. |
| `notice_window` | Ordinary deadlines require provider notice by day 15 after communication. |
| `regulation_alone_falls` | A seven-month regulation can fail while the provision survives. |
| `federalism_survives` | Section 33 cannot cure a division of powers defect. |

### Scope and sources

The model assumes proper execution and tests the law limb of *Collins*. It treats a judge's
order as valid prior approval and retention as lacking individual approval. A location field
alone decides nothing. Neither *Spencer* nor *Bykovets* supplies a retention rule. The
*Tse* comparison concerns emergency interception of private communications. Applying it to
urgent subscriber seizure or a secret order needs a further argument about accountability.

Courts assess *Goodwin* factors, proportionality, statutory purpose, the nature of penalties,
the weight of evidence under *Grant* and remedial choices. The model covers selected federal
routes and one proposed publication. It assumes ordinary reasonableness review and material
defects. Review dates use calendar days without holiday adjustments. It leaves out individual
search conduct, foreign requests, inspections, the open court
principle and a full section 11(d) analysis. Two years is approximated by a 731-day ceiling.
The audit permits only `propext`, `Quot.sound` and `Classical.choice`.

The source register records checks of relevant passages. For the core privacy dispute see
[Spencer](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/14233/1/document.do) at 66,
[Bykovets](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/20302/1/document.do) at 92 and
[Reeves](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/17405/1/document.do) at 29 to 31.

Secondary checks only were
*Laroche*, *Collins*, *Hunter*, *Goodwin*, *Chehil*, *Tse*, *Irwin Toy*, *Oakes*,
*Wigglesworth*, *Schachter*, *Edwards* and *Grant* through Charterpedia. For *Tse* we also
used a [case summary](https://files.slaw.ca/cases/tse_2012-09-26.pdf). For *Oakes* we also
checked the discussion in *Health Services*. We checked *Downtown Eastside* through
*Council of Canadians with Disabilities* and the *Impact Assessment Act Reference* through
the [Court's brief](https://www.scc-csc.ca/judgments-jugements/cb/2023/40195/).

Two AI reviewers (GPT and Gemini) tested the first version with Lean counterexamples.
The model was rewritten to fix what they found. No lawyer has reviewed it.

## The two sides

**Supporters** say that investigations stall when providers cannot answer a court order or when the data is already gone. They also say that Part 2 gives no new access by itself.

**Critics** say that stored metadata is a target for attackers, that secret orders damage trust, and that the costs push companies out of Canada. The Senate committee supported modernizing lawful access, but it also recorded "significant concerns" about privacy, cybersecurity and competitiveness.

## Timeline (2026)

| Date | Event |
| --- | --- |
| March 12 | Introduced in the House of Commons |
| June 18 | Passed by the House, with amendments |
| November 26 | Senate committee reports the bill with amendments |
| December 3 | Passed by the Senate, 58 to 6, with 3 abstentions |
| December 9 | House accepts eight items, changes one and rejects the others |
| December 14 | Senate does not insist on its amendments |
| Next | Royal assent. Part 1 starts 180 days later, except clause 39. Part 2 starts by cabinet order. |

## Sources

- [LEGISinfo: Bill C-22](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)
- [Bill text as passed by the House, June 18](https://www.parl.ca/DocumentViewer/en/45-1/bill/C-22/third-reading). This text does not include the later Senate changes.
- [Senate committee report with the amendment text, November 26](https://sencanada.ca/en/content/sen/chamber/451/journals/107jr_2026-11-26-e)
- [Senate Journals, December 14](https://sencanada.ca/en/content/sen/chamber/451/journals/114jr_2026-12-14-e), with the House's reply
- [Senate Debates, December 14](https://sencanada.ca/en/content/sen/chamber/451/debates/114db_2026-12-14-e)
- [Ceiba Law: what the bill means for technology companies](https://ceiba.law/insights/bill-c-22-senate-committee-amendments-tech-industry)
- [Charterpedia: section 8](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art8.html), [section 1](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art1.html), [section 33](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art33.html) and [section 52(1)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art521.html), Justice Canada
- [*R. v. Bykovets*, 2024 SCC 6, case in brief](https://www.scc-csc.ca/judgments-jugements/cb/2024/40269/)
- [*Council of Canadians with Disabilities*, 2022 SCC 27](https://www.canlii.org/en/ca/scc/doc/2022/2022scc27/2022scc27.html), on public interest standing
- [*Reference re Same-Sex Marriage*, 2004 SCC 79](https://www.canlii.org/en/ca/scc/doc/2004/2004scc79/2004scc79.html), on a draft law
- [Charterpedia: section 2(b)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art2b.html) and [section 24(1)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art241.html), Justice Canada
- [*Federal Courts Act*, section 18.1](https://laws-lois.justice.gc.ca/eng/acts/F-7/section-18.1.html)

## Images from the post

The images are © Build Canada and are kept here for reference. They are stored with Git LFS, so run `git lfs install` before you clone.

<p>
<img src="assets/build-canada/1.jpg" width="24%" alt="Build Canada: Bill C-22 has passed the Senate and now awaits royal assent">
<img src="assets/build-canada/2.jpg" width="24%" alt="Build Canada: what Bill C-22 does">
<img src="assets/build-canada/3.jpg" width="24%" alt="Build Canada: Senate changes that were kept and struck">
<img src="assets/build-canada/4.jpg" width="24%" alt="Build Canada: quotes from Windscribe, Signal and Meta">
</p>

This is a summary and a simplified model, not legal advice. Talk to a constitutional lawyer before you act on it.
