# Bill C-22 in short

[TL;DR](README-TLDR.md) | **English** | [Español](README.es.md) | [Français](README.fr.md) | [한국어](README.ko.md) | [繁體中文](README.zh-Hant.md) | [简体中文](README.zh.md)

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
- CSIS can also ask for a yes or no answer. Section 20.22 has no separate suspicion test.
  It operates within the CSIS mandate under [section 12](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-12.html)
  and [section 16](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-16.html).
  Section 12 limits collection to what is strictly necessary for investigating suspected threats
  on reasonable grounds. Section 16 deals with assistance in gathering foreign intelligence.
- A judge or justice can order any person who provides services to the public to produce subscriber information, such as name, address, email, account numbers and device identifiers. The test is also reasonable grounds to suspect.

**Part 2: duties on electronic service providers** (the *Supporting Authorized Access to Information Act*)

- Cabinet can make regulations that require "core providers" to build access capabilities and to keep categories of metadata for up to six months.
- The Minister of Public Safety can put the same duties on any electronic service provider by order. An order lasts two years at most and needs the Intelligence Commissioner's approval.
- A provider must not disclose an order, its content, or the Minister's invitation to comment on it, unless the Act, the order, the Minister or the *Canada Evidence Act* permits it. This has no end date.
  On request, the Minister must allow disclosure to a regulator if the information is relevant to its work. The Minister can set terms (section 15(2)).
- The usual maximum administrative penalty is $50,000 for an individual and $250,000 for anyone
  else. Each day counts as a separate violation under section 29(3). Default on a compliance
  agreement can double the penalty. Some breaches, such as disclosing an order, can instead
  lead to prosecution. Fines can reach $100,000 and $500,000 respectively for each day.

**Limits in Part 2**

- Regulations cannot require data that reveals message content, web browsing history or social media activities. We assume those exclusions also apply to orders. We assume only cabinet must find that each category and all its parts are essential. Both readings are open to debate.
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
| Minister may consult the committee before recommending regulations (4(b)(vii)) | Kept |
| Secrecy also covers information about committee consultations (4(e)(i)) | Kept |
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
| Metadata retention | Section 8 of the *Charter* (unreasonable search or seizure): it can store data about people who are not suspected of anything, with no judge. In *Bykovets* (2024), the Court held that a police request for an IP address was a search. Challengers argue that the law makes the provider act for the state. Whether forced storage counts as a search or seizure is disputed. | A company stores the data, not the state. Police still need a separate legal power to get it. | Highest, if the rules are broad |
| Secrecy of orders | Section 2(b) (expression): the ban has no end date and covers even the invitation to comment. The government's [Charter Statement](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html) says that it engages this right. | Section 1 (reasonable limits): it protects police methods, and the Minister must weigh the public interest in disclosure. | Medium |
| Confirmation demands by police and CSIS | Section 8: no judge approves them first. CSIS section 20.22 adds no suspicion test of its own to the limits in sections 12 and 16. | They give one basic fact, and the provider can ask a judge to cancel them. | Medium |
| Urgent seizure of subscriber information | Section 8: there is no order from a judge, and the section does not require notice afterwards. | Courts have long accepted urgent searches, and the conditions for an order must exist. | Medium |
| Subscriber-information order | Section 8: suspicion is a lower test than the usual "reasonable grounds to believe". | A judge approves it, and courts have accepted the suspicion test for some searches. | Lower |
| Part 2 as a whole | Division of powers: it regulates local businesses, which is usually provincial. | Criminal law and telecommunications are federal. | Lower |

This ranking is an opinion, not a Lean result. The government's Charter Statement from April 2026 does not mention metadata or retention at all.

### Who can sue, where and when

- **Now:** nobody can ask a court to strike the bill down, because it is not law yet. The federal cabinet can ask the Supreme Court for an opinion, and a provincial cabinet can ask its own court of appeal.
- **After royal assent:** a person or company whose own rights are affected can sue the Attorney General of Canada, usually in a provincial superior court. A public interest group can also sue if the court grants it standing. A company does not hold its customers’ privacy rights. In *Rogers* ([2016 ONSC 70, summary](https://www.blg.com/en/insights/2016/01/production-order-challenge-results-in-recognition-of-duty-to-assert-consumer-privacy-rights)), one Ontario trial judge let Rogers and Telus argue those rights against orders to produce records.
- **The main obstacle is timing.** Retention has no regulation and no order yet, so the government can argue that a case is too early. The case gets stronger when a regulation or order exists.
- **After a confirmation demand:** a provider can apply in writing within five business days
  of receipt. For a police demand, it must notify the officer before the answer is due and
  apply to a judge in the district of receipt. For CSIS, it must apply to the Federal Court
  before the answer is due. It must first notify a CSIS employee and the judge, using Form 0.2
  for the judge.
- **After a regulation or order:** the Federal Court can review it. It can cancel one bad regulation or order while the law stays. For an order or decision, the usual deadline is 30 days after communication, subject to extension. Section 17 also requires a provider to give the Minister written notice with a copy of the notice of application at least 15 clear days before filing.
  Under [section 27 of the Interpretation Act](https://laws-lois.justice.gc.ca/PDF/I-21.pdf),
  neither the notice day nor the filing day counts toward those 15 days. If the decision arrives
  on day 0 and filing is due on day 30, notice is due by day 14. Whether those rules cover a
  regulation is a separate question.
- **In a criminal case:** an accused person can challenge a Part 1 power that produced evidence
  against them or a Part 2 rule they are charged with breaking. They can also challenge a Part 2
  rule connected to how evidence was obtained. Exclusion requires a breach of their own rights.
  In [*Big M*](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/43/1/document.do), the Court said any accused can challenge the law behind the charge.
  A provider can challenge a police confirmation demand if charged with disobeying it without lawful excuse. The maximum fine is $5,000 (Criminal Code section 487.0197).
- **Parliament's answer:** the bill does not use the notwithstanding clause (section 33). Parliament could use it later to keep the law working despite sections 2 or 8, for five years at a time.
  In [*English Montreal School Board*](https://www.scc-csc.ca/judgments-jugements/cb/2026/41231/), four of seven judges said a court can still declare a Charter breach without stopping the law. The Court made no such declaration there.

We found no lawsuit as of December 16, 2026. OpenMedia told [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/) that it will "look to support a court challenge".

## The Lean model

[Lean](https://lean-lang.org) checks whether a conclusion follows from a set of assumptions.
It cannot check that the assumptions are true, and it cannot predict a judge.
For example, the bill gives cabinet a choice of start date for Part 2. Lean checks two
examples. In one, no provider has to store data on day 180. In the other, a provider does.

### Reading the results

**What is proved?** The 180-day start for Part 1 cannot tell us when storage starts.
Lean also checks what happens if a court accepts either side's argument about privacy.

**What is assumed?** Imagine a provider must keep IP addresses for six months. The data
stays with the company. The rule gives police no power to read it. Assume the purpose is
investigation, users lose control and the rule covers many people under no suspicion.
Assume the provider would otherwise delete the data sooner.
Assume also that the government fails to justify the limit.

**What must a court decide?** Section 8 protects people against unreasonable searches
and seizures. Does storing data count as state interference with privacy? The following
decisions explain why the answer matters.

- [Spencer] treated a police request linking a person to anonymous online activity as a search.
- [Bykovets] reached that result for a police request for an IP address.
- [Reeves] held that taking a computer took away control of its data even before police read it.

All three examples assume users can reasonably expect privacy in the stored data.
In both winning examples, the court accepts the *Reeves* argument about loss of control.
It also finds that the rule covers too many people to be reasonable.
In the losing example, the court finds no state intrusion when the provider alone stores the data.
Police still need separate authority to get the data.

There are two more arguments for users. *Broyles* and *Buhay* ask whether a private party
would have acted the same way without state involvement. *Eldridge* explains when the
Charter applies to a private body carrying out a government program.
[ABlawg](https://ablawg.ca/2026/10/19/decrypting-bill-c-22-part-2-keeping-tabs-c-22-and-the-year-now-half-year-of-metadata-retention/)
argues that forced storage makes providers act for the state. That is commentary.
*Dyment* concerned a taking without consent. *McKinlay* treated compulsory production
of records as a seizure. Applying either argument to storage alone is disputed.

*Collins* asks whether a search was authorized, whether the law was reasonable and whether
the search was carried out reasonably. Here we assume proper execution and test the law.
*Goodwin* explains how a court weighs the purpose, reliability and safeguards of a search.
*Chehil* concerns false alarms by a search method. A rule can cover many people even if it makes no errors.
*Tse* found that an emergency wiretap law lacked accountability, including notice afterwards.
Applying that reasoning to urgent seizures or secret orders is a further assumption.
In *Wakeling*, three judges saw no need for separate notice of sharing when people already got notice of the wiretap. The government could argue that other safeguards suffice here too.

Section 1 lets the government defend a limit on a right. *Oakes* requires an important goal
and a proportionate way of reaching it. A court weighs the evidence. When neither party
proves a point, the side that had to prove it loses that point.

| Theorem | What Lean checks |
| --- | --- |
| `post_claim_does_not_follow` | Starting Part 1 on day 180 need not start storage. |
| `retention_by_day_180_is_possible` | Cabinet can require storage by day 180. |
| `expired_order_requires_nothing` | An expired order stops requiring storage. |
| `government_must_justify_iff` | For five of seven powers, government must justify any search. |
| `subscriber_burden` | The challenger must show a judge-approved search law is unreasonable. |
| `subscriber_defect` | A judge-approved search breaches section 8 if the court finds too many false alarms. |
| `confirmation_open` | The model does not decide if a police demand for a yes or no answer is a search. |
| `capability_open` | The model does not decide if requiring access tools breaches section 8. |
| `premises_do_not_decide` | On the same storage facts, the challenger can win against the Act, win against the regulation alone or lose both challenges. |
| `retention_win_requires_duty` | The model requires a binding duty for a win over actual storage. |

Five measures lack individual approval. They are police and CSIS demands,
urgent seizure, storage and access tools. The challenger must first establish a search.

### Other rights and remedies

Section 2(b) protects expression. A provider may still face limits if permission to speak
comes with conditions. Section 7 protects life, liberty and personal security. The model
asks if a law harms one of them for no related reason, goes too far in whom it covers or
causes harm grossly out of proportion to its goal. Section 11 gives people charged with
an offence protections such as a fair trial. A court decides whether an administrative
process is criminal in substance or carries a truly punitive consequence.

Section 24(1) allows a court to give a person a fair remedy for a breach of their rights.
Section 24(2) requires exclusion of evidence linked to a breach if admitting it would
discredit the justice system. *Grant* asks how serious the conduct was, how it affected
the accused and how much deciding the case on its merits matters to society.

Section 33 lets Parliament temporarily override section 2 or sections 7 to 15. It cannot
give Parliament a power that belongs to a province. A rule on a provincial matter may
still stand if it is closely enough connected to a valid federal law.

| Theorem | What Lean checks |
| --- | --- |
| `conditional_permission_can_limit` | Permission to speak can leave a publication banned. |
| `different_proceedings` | Section 11 covers prosecution but can leave a civil penalty out. |
| `part_two_exclusion_possible` | An accused user can have evidence excluded if it is closely linked to a breach of their rights and admission would discredit justice. |
| `ancillary_validity` | A federal law may cover a closely linked provincial matter. |
| `federalism_survives` | An override cannot fix a lack of federal power. |
| `notice_window` | With both usual deadlines, a provider must give notice by day 14. |
| `unbalanced_disclosure` | On review, a disclosure decision fails if the Minister skipped the required weighing of interests. |
| `regulation_alone_falls` | In one example, a seven-month rule exceeds the Act while the power to require six months stands. |
| `charter_regulation_falls` | In one example, a six-month rule fits the Act but breaches the Charter. The Act stands. |
| `tailored_first` | The model rules out striking down the whole law if the court finds a narrower remedy fits. |

### Scope and sources

The model tests the law allowing storage on a permitted category. It tests the actual
regulation separately on the same facts. The model allows review of a regulation or order once
made, even before it applies, if the dispute is ready. A later disclosure decision has
its own review. Each case tests one target. We leave out secrecy about exemptions under sections 14(a) and (e).
Courts decide constitutional questions for themselves. We assume ordinary review for reasonableness on other issues and an error serious enough for relief.
The court decides whether the Act itself requires the limit or an official chose it. We count calendar days without holiday adjustments and use a 731-day
ceiling for two years. We leave out inspections, foreign requests, public access to court
proceedings and a full test of the presumption of innocence under section 11(d).

[Bill.lean](C22/Bill.lean) records the text. [Analysis.lean](C22/Analysis.lean) gives
the examples. [Authorities.lean](C22/Authorities.lean) lists the cases and source checks.
We used the Court’s case brief for the vote in *English Montreal School Board*.
We checked the relevant passages in judgments except for the test in *Wigglesworth*.
That case explains when a penalty counts as punishment for section 11. We checked that
test through [Charterpedia][s11].
Other useful summaries include the [wiretap case summary] and the [Court's brief] on
how a province can ask its appeal court for an opinion.

To run the proofs and the [audit](C22/Audit.lean), install
[elan](https://github.com/leanprover/elan) and run `lake build`. Then run `lake env leanchecker C22 C22.Audit` to check the saved proofs again.
The [package](C22/) audit rejects local axioms, uses of `sorry` and unsafe, partial or opaque declarations in imported modules.
It allows Lean’s own constructor helpers. It checks saved declarations, so it cannot check discarded examples.
The audit alone can miss a forged proof. Neither check verifies the law or the assumptions.
Only Lean's `propext`, `Quot.sound` and `Classical.choice` are allowed as basic assumptions.

Three AI reviewers found errors in earlier versions. Those errors were fixed.
No lawyer has reviewed it.

[s11]: https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art11.html
[Spencer]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/14233/1/document.do
[Bykovets]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/20302/1/document.do
[Reeves]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/17405/1/document.do
[wiretap case summary]: https://files.slaw.ca/cases/tse_2012-09-26.pdf
[Court's brief]: https://www.scc-csc.ca/judgments-jugements/cb/2023/40195/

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
