# C-22 法案速览

[TL;DR](README-TLDR.md) | [English](README.md) | [Español](README.es.md) | [Français](README.fr.md) | [한국어](README.ko.md) | [繁體中文](README.zh-Hant.md) | **简体中文**

这里简要介绍加拿大 C-22 法案，即《2026 年合法访问法》（*Lawful Access Act, 2026*），并附有资料来源。内容从两条 X 帖子出发，并逐条对照议会记录核实。文中还有该法案以及法院会采用的宪法检验标准的 [Lean 4 模型](#lean-模型)。

**截至 2026 年 12 月 16 日：** 参众两院均已通过，[正在等待御准](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)，尚未成为法律。

## 两条帖子

> 备受争议的 C-22 法案已在参议院通过，正等待御准。
>
> 180 天后，服务商必须开始存储用户最长 6 个月的元数据。在 AI 驱动网络攻击的时代，这等于把加拿大人变成了靶子。
>
> 有公司告诉参议员，它们可能会离开。

[Build Canada，2026 年 12 月 15 日](https://x.com/buildcanada/status/2132897896316194874)（译文）

> 加拿大如此短视，实在太丢人了。

[Shopify CEO Tobi Lütke，2026 年 12 月 16 日（UTC）](https://x.com/tobi/status/2133038061227503659)，转引上一条帖子（译文）

## 法案做了什么

**第一部分：警方和加拿大安全情报局（CSIS，Canadian Security Intelligence Service）如何获取数据**

- 警方可以要求电信服务商确认，是否为某个人、账户或标识符提供服务。前提是有合理理由怀疑存在犯罪，但不需要法官批准。
- CSIS 也可以要求服务商回答“是”或“否”。第 20.22 条没有单独的怀疑门槛。它在 CSIS 的职权范围内运作，依据[第 12 条](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-12.html)和[第 16 条](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-16.html)。第 12 条把收集限定在调查有合理理由怀疑的威胁所严格必需的范围内。第 16 条涉及协助收集外国情报。
- 法官或治安法官可以命令任何面向公众提供服务的人交出用户信息，例如姓名、地址、邮箱、账号和设备标识。门槛同样是“有合理理由怀疑”。

**第二部分：电子服务商的义务**（新设《支持授权获取信息法》，*Supporting Authorized Access to Information Act*）

- 内阁可以制定法规，要求“核心服务商”建立数据访问能力，并将指定类别的元数据保留最长六个月。
- 公共安全部长可以通过命令，对任何电子服务商施加同样的义务。命令有效期最长两年，并须经情报专员（Intelligence Commissioner）批准。
- 除非该法、命令本身、部长或《加拿大证据法》（*Canada Evidence Act*）允许，服务商不得披露命令、命令的内容，或部长就该命令征求意见的邀请。这项禁令没有终止日期。应请求，部长必须允许向监管机构披露，只要这些信息与其工作有关。部长可以设定条件（第 15(2) 条）。
- 一般的行政罚款上限：个人 5 万加元，其他任何人 25 万加元。依第 29(3) 条，每一天算作一次单独的违规。不履行合规协议，罚款可能加倍。部分违规行为，例如披露命令，可以改为起诉。罚款分别最高可达 10 万加元和 50 万加元，每一天分别计算。

**第二部分的限制**

- 法规不能要求保存会暴露通信内容、网页浏览记录或社交媒体活动的数据。我们假设这些排除同样适用于命令。我们还假设，只有内阁须认定每个类别及其所有部分都是必要的。这两种解读都有争议。
- 保留规定和能力规定本身，并不授权警方或 CSIS 查看个人信息，查看仍需另外的法律授权。负责检查合规情况的检查员，可以查验服务商的电子数据（第 20 条）。
- 用户自行加密的数据，服务商无须解密；除非加密由服务商提供，而且它掌握解密所需的信息。
- 如果遵守规定会引入“系统性漏洞”，服务商可以不遵守。但这一定义不包括只影响已受搜查令或类似授权约束者的风险。

## 逐条核实

| Build Canada 的说法 | 结论 | 记录怎么说 |
| --- | --- | --- |
| 法案已在参议院通过，等待御准 | 正确 | 参议院于 12 月 14 日接受了众议院的答复。 |
| “180 天后，服务商必须开始存储”元数据 | **与条文不符** | 180 天的生效期适用于第一部分（第 40 条）。元数据保留属于第二部分，生效日期由内阁决定（第 47 条），之后还需要法规或部长命令。在众议院通过的文本中，核心服务商名单仍是空的。 |
| 元数据最长保留 6 个月 | 正确，但这是上限 | 见新法第 5(2)(d) 条。 |
| 不能再命令服务商安装监控工具 | 基本正确 | 第 5(2)(b) 条删去了“安装”，但就设备的“使用、运行、管理”作出规定的权力仍在，要求具备技术能力的权力也仍在。 |
| 向议会提交的年度报告被删除 | 正确，但范围有限 | 被删的报告涵盖用户信息命令，以及没有命令的紧急扣押。另一份关于部长命令的年度公开报告仍然保留（第 49 条）。 |
| 有公司表示可能离开 | Signal 的说法有佐证 | [Michael Geist](https://www.michaelgeist.ca/2026/12/i-obviously-believe-it-can-senate-passes-bill-c-22-after-rejecting-an-encryption-safeguard-as-both-unnecessary-and-harmful-to-lawful-access/) 写道，Signal 告诉两院委员会，它宁可离开也不会在服务上妥协。其他公司的说法未单独核实。 |

## 参议院的修改结果如何

| 修改 | 结果 |
| --- | --- |
| 删去要求*安装*设备的权力 | 保留 |
| 设咨询委员会；服务商提出要求时，部长下达命令前必须咨询 | 保留 |
| 部长在建议制定法规前，可以咨询该委员会（4(b)(vii)） | 保留 |
| 保密也涵盖有关咨询委员会磋商的信息（4(e)(i)） | 保留 |
| “系统性漏洞”也涵盖数据被*篡改*的风险，并不再提及国际技术标准 | 保留 |
| 用户信息命令的表格必须写明所需的具体信息，法案原本已有这项要求 | 保留 |
| 部长必须权衡公开命令的公共利益 | 保留 |
| 写明：绕过或削弱电子保护，并造成可信风险的，即构成系统性漏洞 | 否决 |
| *每一项义务*都必须必要且相称 | 被替换。改为部长*命令整体*须符合这一标准，法规则没有这样的明文要求。 |
| 关于用户信息命令和紧急扣押的年度报告 | 否决 |

## 合法吗？可以挑战吗？

**合宪吗？** 目前没有法院作出裁决。法律在法院另有裁定之前，视为有效。最大的未决问题是，强制*公司*存储数据，是否等于*国家*进行搜查或扣押。就这一点，我们没有找到加拿大任何上诉法院的裁决。

**可以就此起诉联邦政府吗？** 可以，但要等到御准之后。《1982 年宪法法》（*Constitution Act, 1982*）第 52(1) 条规定，与宪法不一致的法律，在不一致的范围内无效力。针对特定条文提出挑战，有实际的成功机会。整部法律被推翻的可能性则小得多。

### 哪些部分风险最高

| 措施 | 主要反对论点 | 主要支持论点 | 我们对风险的看法 |
| --- | --- | --- | --- |
| 元数据保留 | 《加拿大权利与自由宪章》（*Canadian Charter of Rights and Freedoms*）第 8 条（不合理的搜查或扣押）：它可能存储毫无嫌疑者的数据，而且无须法官批准。在 *Bykovets*（2024）案中，加拿大最高法院（Supreme Court of Canada）认定，警方索取 IP 地址属于搜查。挑战方主张，这项法律使服务商代国家行事。强制存储是否算搜查或扣押，存在争议。 | 存储数据的是公司，不是国家。警方要获取这些数据，仍需另有法律权力。 | 最高，如果规定范围宽泛 |
| 命令保密 | 第 2(b) 条（言论自由）：禁令没有终止日期，连征求意见的邀请也包括在内。政府的[《宪章》声明](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html)指出，这项权利受到牵涉。 | 第 1 条（合理限制）：它保护警方的手法，而且部长必须权衡公开的公共利益。 | 中等 |
| 警方和 CSIS 的确认要求 | 第 8 条：事前没有法官批准。CSIS 第 20.22 条在第 12 条和第 16 条的限制之外，没有增加自己的怀疑门槛。 | 它们只提供一项基本事实，而且服务商可以请法官撤销。 | 中等 |
| 紧急扣押用户信息 | 第 8 条：没有法官的命令，而且该条文不要求事后通知。 | 法院长期接受紧急搜查，而且发出命令的条件必须存在。 | 中等 |
| 用户信息命令 | 第 8 条：怀疑的门槛低于一般所称的“有合理理由相信”。 | 由法官批准，而且法院对某些搜查接受过怀疑门槛。 | 较低 |
| 第二部分整体 | 权限划分：它规管地方企业，而这通常属于省的权限。 | 刑法和电信属于联邦权限。 | 较低 |

这个排序是一种意见，不是 Lean 的结果。政府 2026 年 4 月的《宪章》声明完全没有提到元数据或保留。

### 谁可以起诉、在哪里、什么时候

- **现在：** 没有人可以请法院推翻这项法案，因为它还不是法律。联邦内阁可以请最高法院提供意见，省内阁也可以请本省的上诉法院提供意见。
- **御准之后：** 权利本身受到影响的个人或公司，可以起诉加拿大总检察长（Attorney General of Canada），通常是向省高等法院（provincial superior court）提出。如果法院承认公益团体具有起诉资格，公益团体也可以起诉。公司并不享有客户的隐私权。在 *Rogers*（[2016 ONSC 70，摘要](https://www.blg.com/en/insights/2016/01/production-order-challenge-results-in-recognition-of-duty-to-assert-consumer-privacy-rights)）案中，安大略省一名初审法官允许 Rogers 和 Telus 针对提供记录的命令援引这些权利。
- **主要障碍是时机。** 保留规定目前还没有法规或命令，因此政府可以主张案件还太早。有了法规或命令之后，案件会更有力。
- **确认要求之后：** 服务商可以在收到要求后五个工作日内提出书面申请。对警方的要求，服务商必须在答复期限届满前通知警员，并向收到要求所在地区的法官申请。对 CSIS 的要求，服务商必须在答复期限届满前向联邦法院申请。它必须先通知一名 CSIS 雇员和法官，向法官的通知使用表格 0.2（Form 0.2）。
- **有法规或命令之后：** 联邦法院（Federal Court）可以进行司法审查。它可以撤销一项有问题的法规或命令，而法律本身继续有效。对于命令或决定，通常的期限是通知服务商后 30 天，可以延长。第 17 条还要求服务商在提出申请至少 15 个整天之前，向部长发出书面通知，并附上申请通知书副本。根据[《解释法》（*Interpretation Act*）第 27 条](https://laws-lois.justice.gc.ca/PDF/I-21.pdf)，通知当天和提出申请当天都不计入这 15 天。如果决定在第 0 天送达，申请期限是第 30 天，则通知最迟须在第 14 天发出。这些规则是否适用于法规，是另一个问题。
- **在刑事案件中：** 被告可以质疑产生对其不利证据的第一部分权力，或其被控违反的第二部分规定。被告也可以质疑与证据取得方式有关的第二部分规定。排除证据要求自己的权利受到侵犯。在 [*Big M*](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/43/1/document.do) 案中，最高法院表示，任何被告都可以质疑作为指控依据的法律。服务商如果因无合法理由不遵守警方确认要求而被起诉，可以质疑该要求。最高罚款 5,000 加元（《刑事法典》（*Criminal Code*）第 487.0197 条）。
- **议会的回应：** 法案没有使用不顾条款（*notwithstanding clause*，第 33 条）。议会日后可以使用它，让法律在不顾第 2 条或第 8 条的情况下继续有效，每次为期五年。在 [*English Montreal School Board*](https://www.scc-csc.ca/judgments-jugements/cb/2026/41231/) 案中，七名法官中有四名表示，法院仍可宣告某项做法违反《宪章》，而不叫停该法律。该案法院没有作出这样的宣告。

截至 2026 年 12 月 16 日，我们没有找到任何诉讼。OpenMedia 告诉 [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/)，它将“设法支持法庭挑战”（译文）。

## Lean 模型

[Lean](https://lean-lang.org) 负责检查一个结论是否由一组假设推出。它无法检查假设是否为真，也无法预测法官会怎么判。例如，法案让内阁可以选择第二部分的生效日期。Lean 检查两个例子。一个例子中，第 180 天时没有服务商必须存储数据。另一个例子中，有服务商必须存储。

### 如何阅读结果

**证明了什么？** 第一部分 180 天的生效期，无法告诉我们存储何时开始。Lean 还检查：如果法院接受任何一方关于隐私的论点，会怎样。

**假设了什么？** 设想一个服务商必须把 IP 地址保存六个月。数据仍在公司手中。该规定没有给警方读取数据的权力。假设目的是调查，用户失去控制，而且这项规定涵盖许多不受怀疑的人。假设服务商原本会更早删除数据。再假设政府没能证明这项限制是合理的。

**法院必须决定什么？** 第 8 条保护人们不受不合理的搜查和扣押。存储数据算不算国家干预隐私？下面的判决说明了这个答案为什么重要。

- [Spencer] 把警方将某人与匿名网络活动联系起来的请求，视为搜查。
- [Bykovets] 对警方索取 IP 地址的请求，得出同样的结果。
- [Reeves] 认定，拿走电脑，即使警方还没读取，也已使人失去对其中数据的控制。

三个例子都假设，用户对所存数据有合理的隐私期待。在两个胜诉的例子中，法院接受 *Reeves* 关于失去控制的论点，并认定这项规定涵盖的人太多，不合理。在败诉的例子中，法院认定，数据只由服务商存储时，没有国家干预。警方仍需另外的授权才能获取数据。

还有两个有利于用户的论点。*Broyles* 和 *Buhay* 问的是，没有国家介入时，私人一方是否也会这样做。*Eldridge* 说明，私人机构执行政府项目时，《宪章》何时适用。[ABlawg](https://ablawg.ca/2026/10/19/decrypting-bill-c-22-part-2-keeping-tabs-c-22-and-the-year-now-half-year-of-metadata-retention/) 主张，强制存储使服务商代国家行事。这是评论意见。*Dyment* 涉及未经同意的取得。*McKinlay* 把强制提供记录视为扣押。把任一论点用于单纯的存储，仍有争议。

*Collins* 问的是：搜查有没有授权，法律是否合理，搜查的执行是否合理。这里我们假设执行得当，只检验法律。*Goodwin* 说明法院如何权衡搜查的目的、可靠性和保障措施。*Chehil* 涉及搜查方法的误报。即使一项规定没有出错，它涵盖的人也可能很多。*Tse* 认定，一项紧急窃听法律缺乏问责机制，包括事后通知。把这一推理用于紧急扣押或秘密命令，是进一步的假设。在 *Wakeling* 案中，三名法官认为，人们已经收到窃听通知时，无须另外通知信息共享。政府可以主张，这里其他保障措施也足够。

第 1 条让政府可以为对权利的限制辩护。*Oakes* 要求目标重要，且达成目标的方式相称。法院权衡证据。当双方都没有证明某一点时，负有证明责任的一方在该点上败诉。

| 定理 | Lean 检查什么 |
| --- | --- |
| `post_claim_does_not_follow` | 第一部分在第 180 天生效，不一定使存储开始。 |
| `retention_by_day_180_is_possible` | 内阁可以要求在第 180 天前开始存储。 |
| `expired_order_requires_nothing` | 过期的命令不再要求存储。 |
| `government_must_justify_iff` | 七项权力中有五项，政府必须为任何搜查辩护。 |
| `subscriber_burden` | 挑战方必须证明，经法官批准的搜查法律不合理。 |
| `subscriber_defect` | 经法官批准的搜查，如果法院认定误报过多，仍违反第 8 条。 |
| `confirmation_open` | 模型不决定，警方要求“是”或“否”的答复是否算搜查。 |
| `capability_open` | 模型不决定，要求提供访问工具是否违反第 8 条。 |
| `premises_do_not_decide` | 同样的存储事实，挑战方可能推翻法案，可能只推翻法规，也可能两项都败诉。 |
| `retention_win_requires_duty` | 模型要求有具约束力的义务，才能就实际存储获胜。 |

有五项措施没有个别批准。它们是警方和 CSIS 的要求、紧急扣押、存储和访问工具。挑战方必须先证明存在搜查。

### 其他权利与救济

第 2(b) 条保护表达自由。如果发言许可附有条件，服务商仍可能受到限制。第 7 条保护生命、自由和人身安全。模型询问，一项法律是否无关联理由地损害其中之一，涵盖对象是否过宽，或造成的伤害是否与其目标严重不成比例。第 11 条给被控犯罪的人提供公平审判等保护。法院判断，一项行政程序在实质上是否属于刑事性质，或带来真正的惩罚性后果。

第 24(1) 条允许法院在个人权利受到侵犯时，给予公平的救济。第 24(2) 条规定，如果采纳与侵权有关联的证据会使司法制度蒙羞，就必须排除该证据。*Grant* 问的是：行为有多严重，对被告有什么影响，以及依案件实体作出裁决对社会有多重要。

第 33 条让议会可以暂时凌驾第 2 条或第 7 至 15 条。它不能赋予议会本属于省的权力。涉及省级事项的规则，如果与有效的联邦法律联系足够紧密，仍可成立。

| 定理 | Lean 检查什么 |
| --- | --- |
| `conditional_permission_can_limit` | 发言许可可能仍使某项出版被禁止。 |
| `different_proceedings` | 第 11 条涵盖起诉，但可能不涵盖民事罚款。 |
| `part_two_exclusion_possible` | 被控用户可以请求排除证据，只要证据与其权利受到的侵犯紧密相关，且采纳会使司法制度蒙羞。 |
| `ancillary_validity` | 联邦法律可以涵盖与之紧密联系的省级事项。 |
| `federalism_survives` | 凌驾条款不能弥补联邦权力的缺失。 |
| `notice_window` | 在两个通常的期限下，服务商最迟必须在第 14 天发出通知。 |
| `unbalanced_disclosure` | 复核时，如果部长跳过了必须进行的利益权衡，披露决定即告失败。 |
| `regulation_alone_falls` | 在一个例子中，七个月的规定超出该法授权，而要求六个月的权力仍然有效。 |
| `charter_regulation_falls` | 在一个例子中，六个月的规定符合该法，但违反《宪章》。该法仍然有效。 |
| `tailored_first` | 如果法院认为较窄的救济可行，模型排除推翻整部法律。 |

### 范围与来源

模型检验允许对某个获准类别进行存储的法律。它在同样的事实上，另行检验实际的法规。模型允许在法规或命令作出后就进行审查，即使它尚未适用，只要争议已经成熟。之后的披露决定有自己的审查。每个案例只检验一个对象。我们没有涵盖第 14 条 (a) 项和 (e) 项豁免的保密问题。法院自行判断宪法问题。对其他问题，我们假设适用一般的合理性审查，以及严重到足以给予救济的错误。法院判断，限制是该法本身要求的，还是官员选择的。我们按日历日计算，不考虑假日调整，并用 731 天作为两年的上限。我们没有涵盖检查、外国请求、公众旁听法庭程序，以及对第 11(d) 条无罪推定的完整检验。

[Bill.lean](C22/Bill.lean) 记录法案文本。[Analysis.lean](C22/Analysis.lean) 给出例子。[Authorities.lean](C22/Authorities.lean) 列出案例和来源核对。关于 *English Montreal School Board* 的表决，我们采用了法院的案件摘要。我们在判决书中核对了相关段落，*Wigglesworth* 中的检验除外。该案说明什么情况下处罚算第 11 条所称的惩罚。我们通过 [Charterpedia][s11] 核对了这项检验。其他有用的摘要包括[窃听案摘要][wiretap case summary]，以及[法院关于省如何请其上诉法院提供意见的简介][Court's brief]。

要运行证明和[审计](C22/Audit.lean)，请安装 [elan](https://github.com/leanprover/elan)，然后运行 `lake build`。再运行 `lake env leanchecker C22 C22.Audit`，重新检查已保存的证明。[软件包](C22/)审计会拒绝本地公理、`sorry`，以及导入模块中不安全、部分或不透明的声明。它允许 Lean 自带的构造器辅助项。它检查已保存的声明，因此无法检查被丢弃的例子。单靠审计，可能漏掉伪造的证明。这两项检查都不能验证法律或假设。只允许 Lean 的 `propext`、`Quot.sound` 和 `Classical.choice` 作为基本假设。

三个 AI 审阅者在早期版本中发现了错误。这些错误已修正。没有律师审阅过它。

[s11]: https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art11.html
[Spencer]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/14233/1/document.do
[Bykovets]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/20302/1/document.do
[Reeves]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/17405/1/document.do
[wiretap case summary]: https://files.slaw.ca/cases/tse_2012-09-26.pdf
[Court's brief]: https://www.scc-csc.ca/judgments-jugements/cb/2023/40195/

## 双方观点

**支持者**认为，服务商无法执行法院命令，或者数据早已删除，都会让调查停滞。他们还强调，第二部分本身并不授予新的数据访问权。

**批评者**认为，集中存储的元数据会成为攻击目标，秘密命令会损害信任，合规成本会把公司推出加拿大。参议院委员会支持更新合法访问制度，但也对隐私、网络安全和企业竞争力表达了“重大关切”（译文）。

## 时间线（2026 年）

| 日期 | 事件 |
| --- | --- |
| 3 月 12 日 | 在众议院提出 |
| 6 月 18 日 | 众议院修正后通过 |
| 11 月 26 日 | 参议院委员会提交报告，附修正案 |
| 12 月 3 日 | 参议院以 58 票赞成、6 票反对、3 票弃权通过 |
| 12 月 9 日 | 众议院接受八项，修改一项，其余否决 |
| 12 月 14 日 | 参议院不再坚持其修正案 |
| 下一步 | 御准。第一部分在 180 天后生效（第 39 条除外），第二部分由内阁下令生效。 |

## 来源

- [LEGISinfo：C-22 法案](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)
- [众议院 6 月 18 日通过的法案文本](https://www.parl.ca/DocumentViewer/en/45-1/bill/C-22/third-reading)。这份文本不含参议院后来的修改。
- [参议院委员会报告及修正案原文，11 月 26 日](https://sencanada.ca/en/content/sen/chamber/451/journals/107jr_2026-11-26-e)
- [参议院议事录，12 月 14 日](https://sencanada.ca/en/content/sen/chamber/451/journals/114jr_2026-12-14-e)，含众议院的答复
- [参议院辩论记录，12 月 14 日](https://sencanada.ca/en/content/sen/chamber/451/debates/114db_2026-12-14-e)
- [Ceiba Law：法案对科技公司的影响](https://ceiba.law/insights/bill-c-22-senate-committee-amendments-tech-industry)
- [Charterpedia：第 8 条](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art8.html)、[第 1 条](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art1.html)、[第 33 条](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art33.html)和[第 52(1) 条](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art521.html)，加拿大司法部（Justice Canada）
- [*R. v. Bykovets*, 2024 SCC 6，案件摘要](https://www.scc-csc.ca/judgments-jugements/cb/2024/40269/)
- [*Council of Canadians with Disabilities*, 2022 SCC 27](https://www.canlii.org/en/ca/scc/doc/2022/2022scc27/2022scc27.html)，关于公益诉讼资格
- [*Reference re Same-Sex Marriage*, 2004 SCC 79](https://www.canlii.org/en/ca/scc/doc/2004/2004scc79/2004scc79.html)，关于法律草案
- [Charterpedia：第 2(b) 条](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art2b.html)和[第 24(1) 条](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art241.html)，加拿大司法部
- [《联邦法院法》（*Federal Courts Act*）第 18.1 条](https://laws-lois.justice.gc.ca/eng/acts/F-7/section-18.1.html)

以上来源均为英文。本翻译由 AI 完成，未经律师或专业翻译人员审阅。

## 帖子配图

图片版权归 Build Canada 所有，仅供参考。图片用 Git LFS 存储，克隆前请先运行 `git lfs install`。

<p>
<img src="assets/build-canada/1.jpg" width="24%" alt="Build Canada：C-22 法案已在参议院通过，等待御准">
<img src="assets/build-canada/2.jpg" width="24%" alt="Build Canada：C-22 法案的内容">
<img src="assets/build-canada/3.jpg" width="24%" alt="Build Canada：参议院修改的保留与删除">
<img src="assets/build-canada/4.jpg" width="24%" alt="Build Canada：Windscribe、Signal 和 Meta 的发言">
</p>

这是摘要和简化的模型，不构成法律意见。采取行动之前，请先咨询宪法方面的律师。
