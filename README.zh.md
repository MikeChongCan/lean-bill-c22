# C-22 法案速览

[English](README.md) | [Español](README.es.md) | [Français](README.fr.md) | [繁體中文](README.zh-Hant.md) | **简体中文**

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
- 法官或治安法官可以命令任何面向公众提供服务的人交出用户信息，例如姓名、地址、邮箱、账号和设备标识。门槛同样是“有合理理由怀疑”。

**第二部分：电子服务商的义务**（新设《支持授权获取信息法》，*Supporting Authorized Access to Information Act*）

- 内阁可以制定法规，要求“核心服务商”建立数据访问能力，并将指定类别的元数据保留最长六个月。
- 公共安全部长可以通过命令，对任何电子服务商施加同样的义务。命令有效期最长两年，并须经情报专员（Intelligence Commissioner）批准。
- 除非该法、命令本身、部长或《加拿大证据法》（*Canada Evidence Act*）允许，服务商不得披露命令、命令的内容，或部长就该命令征求意见的邀请。这项禁令没有终止日期。
- 一般的行政罚款上限：个人 5 万加元，其他主体 25 万加元。部分违规行为，例如披露命令，可以改为起诉：罚款最高可达 10 万加元和 50 万加元，每一天分别计算。

**第二部分的限制**

- 元数据保留规定不能要求保存会暴露通信内容、网页浏览记录或社交媒体活动的数据。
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
| 元数据保留 | 《加拿大权利与自由宪章》（*Canadian Charter of Rights and Freedoms*）第 8 条（不合理的搜查或扣押）：它可能存储毫无嫌疑者的数据，而且无须法官批准。在 *Bykovets*（2024）案中，加拿大最高法院（Supreme Court of Canada）连 IP 地址也加以保护。 | 存储数据的是公司，不是国家。警方要获取这些数据，仍需另有法律权力。 | 最高，如果规定范围宽泛 |
| 命令保密 | 第 2(b) 条（言论自由）：禁令没有终止日期，连征求意见的邀请也包括在内。政府的[《宪章》声明](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html)指出，这项权利受到牵涉。 | 第 1 条（合理限制）：它保护警方的手法，而且部长必须权衡公开的公共利益。 | 中等 |
| 警方和 CSIS 的确认要求 | 第 8 条：事前没有法官批准。CSIS 的版本没有明文的怀疑门槛。 | 它们只提供一项基本事实，而且服务商可以请法官撤销。 | 中等 |
| 紧急扣押用户信息 | 第 8 条：没有法官的命令，而且该条文不要求事后通知。 | 法院长期接受紧急搜查，而且发出命令的条件必须存在。 | 中等 |
| 用户信息命令 | 第 8 条：怀疑的门槛低于一般所称的“有合理理由相信”。 | 由法官批准，而且法院对某些搜查接受过怀疑门槛。 | 较低 |
| 第二部分整体 | 权限划分：它规管地方企业，而这通常属于省的权限。 | 刑法和电信属于联邦权限。 | 较低 |

这个排序是一种意见，不是 Lean 的结果。政府 2026 年 4 月的《宪章》声明完全没有提到元数据或保留。

### 谁可以起诉、在哪里、什么时候

- **现在：** 没有人可以请法院推翻这项法案，因为它还不是法律。联邦内阁可以请最高法院提供意见，省内阁也可以请本省的上诉法院提供意见。
- **御准之后：** 权利本身受到影响的个人或公司，可以起诉加拿大总检察长（Attorney General of Canada），通常是向省高等法院（provincial superior court）提出。如果法院承认公益团体具有起诉资格，公益团体也可以起诉。公司不能单纯依靠客户的隐私权。
- **主要障碍是时机。** 保留规定目前还没有法规或命令，因此政府可以主张案件还太早。有了法规或命令之后，案件会更有力。
- **有法规或命令之后：** 联邦法院（Federal Court）可以进行司法审查。它可以撤销一项有问题的法规或命令，而法律本身继续有效。一般而言，针对一项决定提出申请的期限是 30 天，而且服务商在提出申请至少 15 天之前，还必须向部长发出书面通知，并附上申请书副本（新法第 17 条）。
- **在刑事案件中：** 被告可以质疑产生证据的那项权力。要排除证据，被告必须证明自己的权利受到侵犯。
- **议会的回应：** 法案没有使用不顾条款（*notwithstanding clause*，第 33 条）。议会日后可以使用它，让法律在不顾第 2 条或第 8 条的情况下继续有效，每次为期五年。

截至 2026 年 12 月 16 日，我们没有找到任何诉讼。OpenMedia 告诉 [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/)，它将“设法支持法庭挑战”（译文）。

## Lean 模型

[Lean](https://lean-lang.org) 负责检查每个结论是否由其假设推出。它无法检查假设是否为真，也无法预测法官会怎么判。因此这个模型把几样东西分开处理：法案的文字、法律检验标准、几项明列的前提，以及只有法院才能作出的认定。

| 文件 | 内容 |
| --- | --- |
| [`C22/Bill.lean`](C22/Bill.lean) | 生效日期、保留规定、命令、豁免和保障措施，按条文列出 |
| [`C22/Constitution.lean`](C22/Constitution.lean) | 《宪章》第 1、2(b)、8 条，联邦权力，第 52(1) 条，谁要证明什么 |
| [`C22/Challenge.lean`](C22/Challenge.lean) | 谁可以起诉、走哪条途径、什么时候 |
| [`C22/Analysis.lean`](C22/Analysis.lean) | 各项定理 |
| [`C22/Audit.lean`](C22/Audit.lean) | 如果下面任何定理用了 `sorry` 或自定义公理，就让构建失败 |

| 定理 | 含义 |
| --- | --- |
| `post_claim_does_not_follow` | “180 天后，服务商必须开始存储”不能从法案推出。 |
| `retention_by_day_180_is_possible` | 如果内阁及时行动，到那时仍有可能做到。 |
| `expired_order_requires_nothing` | 命令的最后一天过后，它不再要求存储。保密义务可以继续。 |
| `government_must_justify_iff` | 七项建模措施中，有四项事前没有法官。如果法院认定其中一项属于搜查，政府就必须证明它是合理的。 |
| `retention_turns_on_section_eight` | 如果保留规定属于联邦权力范围，而且没有限制言论，结果完全取决于第 8 条和第 1 条。 |
| `secrecy_turns_on_section_one` | 在模型的前提下，如果保密属于联邦权力范围，结果完全取决于第 1 条。 |
| `premises_do_not_decide` | 模型的前提与两种结果都相容：所有措施都站得住，或只有保留规定被推翻。这是关于模型的事实，不能证明法律不明确。 |
| `no_declaration_before_assent` | 御准之前，不能请求法院宣告法案无效。 |
| `part_one_not_in_federal_court_review` | 第二部分下的联邦法院审查，不涵盖第一部分中警方和 CSIS 的权力。 |
| `one_path_to_win` | 一组足以击败保留规定的认定。还有其他组合。 |

要自行检查，请安装 [elan](https://github.com/leanprover/elan)，然后运行 `lake build`。

这个模型涵盖对法律本身的挑战，不涵盖对某一次搜查、某项法规或某项命令的挑战。它没有涵盖《宪章》第 7 条和第 11 条、外国请求、检查、自愿披露，以及救济方式的选择。两个 AI 审阅者（GPT 和 Gemini）用 Lean 反例测试了第一版，模型也依其发现重写。没有律师审阅过它。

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
