# C-22 法案速覽

[English](README.md) | [Español](README.es.md) | [Français](README.fr.md) | **繁體中文** | [简体中文](README.zh.md)

這份簡要說明附有資料來源，介紹加拿大 C-22 法案，即《2026 年合法存取法》（*Lawful Access Act, 2026*）。內容從兩則 X 貼文出發，並對照國會紀錄逐一查證。文中也有這項法案，以及法院會採用的憲法檢驗標準的 [Lean 4 模型](#lean-模型)。

**截至 2026 年 12 月 16 日：** 兩院均已通過，[正等待御准](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)，尚未成為法律。

## 兩則貼文

> 備受爭議的 C-22 法案已通過參議院，正等待御准。
>
> 180 天後，服務供應商必須開始儲存用戶最長 6 個月的中繼資料。在 AI 驅動網路攻擊的年代，這等於替加拿大人背上標靶。
>
> 有公司告訴參議員，它們可能會離開。

[Build Canada，2026 年 12 月 15 日](https://x.com/buildcanada/status/2132897896316194874)（譯文）

> 加拿大如此短視，實在是莫大的恥辱。

[Shopify 執行長 Tobi Lütke，2026 年 12 月 16 日（UTC）](https://x.com/tobi/status/2133038061227503659)，引述上一則貼文（譯文）

## 法案做了什麼

**第一部分：警方和加拿大安全情報局（CSIS，Canadian Security Intelligence Service）如何取得資料**

- 警方可以要求電信服務供應商確認，是否為某個人、帳戶或識別碼提供服務。條件是有合理理由懷疑發生犯罪，但不需要法官核准。
- 法官或治安法官可以命令任何向公眾提供服務的人交出用戶資訊，例如姓名、地址、電子郵件、帳號和裝置識別碼。門檻同樣是「有合理理由懷疑」。

**第二部分：電子服務供應商的義務**（新設的《支持授權取得資訊法》，*Supporting Authorized Access to Information Act*）

- 內閣可以訂定法規，要求「核心服務供應商」建立存取能力，並將指定類別的中繼資料保存最長六個月。
- 公共安全部長可以透過命令，對任何電子服務供應商施加同樣的義務。命令的有效期最長兩年，並須經情報專員（Intelligence Commissioner）核准。
- 除非該法、命令本身、部長或《加拿大證據法》（*Canada Evidence Act*）允許，服務供應商不得披露命令、命令的內容，或部長就該命令徵詢意見的邀請。這項禁令沒有終止日期。
- 一般的行政罰款上限，個人為 5 萬加元，其他主體為 25 萬加元。部分違規行為，例如披露命令，可以改以起訴處理：罰款最高可達 10 萬加元和 50 萬加元，每一天都分別計算。

**第二部分的限制**

- 中繼資料保存規定不能要求保存會揭露通訊內容、網頁瀏覽紀錄或社群媒體活動的資料。
- 保存規定和能力規定本身，並不授權警方或 CSIS 查看個人資訊。這需要另外的法律授權。負責檢查合規情況的檢查員，可以查驗服務供應商的電子資料（第 20 條）。
- 用戶自行加密的資料，服務供應商無須解密。但如果加密是由服務供應商提供，而且它掌握解密的方法，則不在此限。
- 如果遵守規定會帶來「系統性漏洞」，服務供應商可以不遵守。但這項定義不包括只涉及已受搜索票或類似授權約束者的風險。

## 逐項查證

| Build Canada 的說法 | 結論 | 紀錄怎麼說 |
| --- | --- | --- |
| 法案已通過參議院，等待御准 | 正確 | 參議院於 12 月 14 日接受了眾議院的回覆。 |
| 「180 天後，服務供應商必須開始儲存」中繼資料 | **與條文不符** | 180 天的生效期適用於第一部分（第 40 條）。中繼資料保存屬於第二部分，生效日期由內閣決定（第 47 條），之後還需要法規或部長命令。在眾議院通過的文本中，核心服務供應商名單仍是空的。 |
| 中繼資料最長保存 6 個月 | 正確，但這是上限 | 見新法第 5(2)(d) 條。 |
| 不能再命令服務供應商安裝監控工具 | 大致正確 | 第 5(2)(b) 條刪去了「安裝」一詞。但就設備的「使用、運作、管理」訂定規定的權力仍在，要求具備技術能力的權力也仍在。 |
| 向國會提交的年度報告被刪除 | 正確，但範圍有限 | 被刪的報告涵蓋用戶資訊命令，以及未經命令的緊急扣押。另一份關於部長命令的年度公開報告仍然保留（第 49 條）。 |
| 有公司表示可能離開 | Signal 的說法有佐證 | [Michael Geist](https://www.michaelgeist.ca/2026/12/i-obviously-believe-it-can-senate-passes-bill-c-22-after-rejecting-an-encryption-safeguard-as-both-unnecessary-and-harmful-to-lawful-access/) 報導，Signal 告訴兩個委員會，它寧可離開，也不會在服務上讓步。其他公司的說法我們沒有另行查證。 |

## 參議院的修改結果如何

| 修改 | 結果 |
| --- | --- |
| 刪去要求*安裝*設備的權力 | 保留 |
| 設諮詢委員會。服務供應商提出要求時，部長發出命令前必須諮詢該委員會 | 保留 |
| 「系統性漏洞」也涵蓋資料被*竄改*的風險，並不再提及國際技術標準 | 保留 |
| 用戶資訊命令的表格必須寫明所求的具體資訊，法案原本已有這項要求 | 保留 |
| 部長必須權衡披露命令的公共利益 | 保留 |
| 寫明：繞過或削弱電子保護措施，並造成可信風險的，即構成系統性漏洞 | 否決 |
| *每一項義務*都必須必要且相稱 | 被取代。改為部長*命令整體*須符合這項標準，法規則沒有這樣的明文要求。 |
| 關於用戶資訊命令和緊急扣押的年度報告 | 否決 |

## 合法嗎？可以挑戰嗎？

**合憲嗎？** 目前沒有法院作出裁決。法律在法院另有裁定之前，視為有效。最大的未決問題是，強制*公司*儲存資料，是否等於*國家*進行搜索或扣押。就這一點，我們沒有找到加拿大任何上訴法院的裁決。

**可以就此起訴聯邦政府嗎？** 可以，但要等到御准之後。《1982 年憲法法》（*Constitution Act, 1982*）第 52(1) 條規定，與憲法不一致的法律，在不一致的範圍內無效力。針對特定條文提出挑戰，有實際的成功機會。整部法律被推翻的可能性則小得多。

### 哪些部分風險最高

| 措施 | 主要反對論點 | 主要支持論點 | 我們對風險的看法 |
| --- | --- | --- | --- |
| 中繼資料保存 | 《加拿大權利與自由憲章》（*Canadian Charter of Rights and Freedoms*）第 8 條（不合理的搜索或扣押）：它可能儲存毫無嫌疑者的資料，而且無須法官核准。在 *Bykovets*（2024）案中，加拿大最高法院（Supreme Court of Canada）連 IP 位址也加以保護。 | 儲存資料的是公司，不是國家。警方要取得這些資料，仍需另有法律權力。 | 最高，如果規定範圍寬泛 |
| 命令保密 | 第 2(b) 條（言論自由）：禁令沒有終止日期，連徵詢意見的邀請也包括在內。政府的[《憲章》聲明](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html)指出，這項權利受到牽涉。 | 第 1 條（合理限制）：它保護警方的手法，而且部長必須權衡披露的公共利益。 | 中等 |
| 警方和 CSIS 的確認要求 | 第 8 條：事前沒有法官核准。CSIS 的版本沒有明文的懷疑門檻。 | 它們只提供一項基本事實，而且服務供應商可以請法官撤銷。 | 中等 |
| 緊急扣押用戶資訊 | 第 8 條：沒有法官的命令，而且該條文不要求事後通知。 | 法院長期接受緊急搜索，而且發出命令的條件必須存在。 | 中等 |
| 用戶資訊命令 | 第 8 條：懷疑的門檻低於一般所稱的「有合理理由相信」。 | 由法官核准，而且法院對某些搜索接受過懷疑門檻。 | 較低 |
| 第二部分整體 | 權限劃分：它規管地方企業，而這通常屬於省的權限。 | 刑法和電信屬於聯邦權限。 | 較低 |

這個排序是一種意見，不是 Lean 的結果。政府 2026 年 4 月的《憲章》聲明完全沒有提到中繼資料或保存。

### 誰可以起訴、在哪裡、什麼時候

- **現在：** 沒有人可以請法院推翻這項法案，因為它還不是法律。聯邦內閣可以請最高法院提供意見，省內閣也可以請本省的上訴法院提供意見。
- **御准之後：** 權利本身受到影響的個人或公司，可以起訴加拿大總檢察長（Attorney General of Canada），通常是向省高等法院（provincial superior court）提出。如果法院承認公益團體具有起訴資格，公益團體也可以起訴。公司不能單純依靠客戶的隱私權。
- **主要障礙是時機。** 保存規定目前還沒有法規或命令，因此政府可以主張案件還太早。有了法規或命令之後，案件會更有力。
- **有法規或命令之後：** 聯邦法院（Federal Court）可以進行司法審查。它可以撤銷一項有問題的法規或命令，而法律本身繼續有效。一般而言，針對一項決定提出申請的期限是 30 天，而且服務供應商在提出申請至少 15 天之前，還必須向部長發出書面通知，並附上申請書副本（新法第 17 條）。
- **在刑事案件中：** 被告可以質疑產生證據的那項權力。要排除證據，被告必須證明自己的權利受到侵犯。
- **國會的回應：** 法案沒有使用但書條款（*notwithstanding clause*，第 33 條）。國會日後可以使用它，讓法律在不顧第 2 條或第 8 條的情況下繼續有效，每次為期五年。

截至 2026 年 12 月 16 日，我們沒有找到任何訴訟。OpenMedia 告訴 [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/)，它將「設法支持法庭挑戰」（譯文）。

## Lean 模型

[Lean](https://lean-lang.org) 負責檢查每個結論是否由其假設推出。它無法檢查假設是否為真，也無法預測法官會怎麼判。因此這個模型把幾樣東西分開處理：法案的文字、法律檢驗標準、幾項明列的前提，以及只有法院才能作出的認定。

| 檔案 | 內容 |
| --- | --- |
| [`C22/Bill.lean`](C22/Bill.lean) | 生效日期、保存規定、命令、豁免和保障措施，依條文列出 |
| [`C22/Constitution.lean`](C22/Constitution.lean) | 《憲章》第 1、2(b)、8 條，聯邦權力，第 52(1) 條，誰要證明什麼 |
| [`C22/Challenge.lean`](C22/Challenge.lean) | 誰可以起訴、走哪條途徑、什麼時候 |
| [`C22/Analysis.lean`](C22/Analysis.lean) | 各項定理 |
| [`C22/Audit.lean`](C22/Audit.lean) | 如果下面任何定理用了 `sorry` 或自訂公理，就讓建置失敗 |

| 定理 | 含義 |
| --- | --- |
| `post_claim_does_not_follow` | 「180 天後，服務供應商必須開始儲存」不能從法案推出。 |
| `retention_by_day_180_is_possible` | 如果內閣及時行動，到那時仍有可能做到。 |
| `expired_order_requires_nothing` | 命令的最後一天過後，它不再要求儲存。保密義務可以繼續。 |
| `government_must_justify_iff` | 七項建模措施中，有四項事前沒有法官。如果法院認定其中一項屬於搜索，政府就必須證明它是合理的。 |
| `retention_turns_on_section_eight` | 如果保存規定屬於聯邦權力範圍，而且沒有限制言論，結果完全取決於第 8 條和第 1 條。 |
| `secrecy_turns_on_section_one` | 在模型的前提下，如果保密屬於聯邦權力範圍，結果完全取決於第 1 條。 |
| `premises_do_not_decide` | 模型的前提與兩種結果都相容：所有措施都站得住，或只有保存規定被推翻。這是關於模型的事實，不能證明法律不明確。 |
| `no_declaration_before_assent` | 御准之前，不能請求法院宣告法案無效。 |
| `part_one_not_in_federal_court_review` | 第二部分下的聯邦法院審查，不涵蓋第一部分中警方和 CSIS 的權力。 |
| `one_path_to_win` | 一組足以擊敗保存規定的認定。還有其他組合。 |

要自行檢查，請安裝 [elan](https://github.com/leanprover/elan)，然後執行 `lake build`。

這個模型涵蓋對法律本身的挑戰，不涵蓋對某一次搜索、某項法規或某項命令的挑戰。它沒有涵蓋《憲章》第 7 條和第 11 條、外國請求、檢查、自願披露，以及救濟方式的選擇。兩個 AI 審閱者（GPT 和 Gemini）用 Lean 反例測試了第一版，模型也依其發現重寫。沒有律師審閱過它。

## 雙方觀點

**支持者**認為，服務供應商無法回應法院命令，或資料早已不在時，調查就會停擺。他們還說，第二部分本身不會帶來新的存取權限。

**批評者**認為，儲存下來的中繼資料會成為攻擊者的目標，秘密命令會損害信任，成本會把公司推出加拿大。參議院委員會支持更新合法存取制度，但也記錄了對隱私、網路安全和競爭力的「重大關切」（譯文）。

## 時間軸（2026 年）

| 日期 | 事件 |
| --- | --- |
| 3 月 12 日 | 在眾議院提出 |
| 6 月 18 日 | 眾議院修正後通過 |
| 11 月 26 日 | 參議院委員會提交報告，附修正案 |
| 12 月 3 日 | 參議院以 58 票對 6 票通過，另有 3 票棄權 |
| 12 月 9 日 | 眾議院接受八項，修改一項，其餘否決 |
| 12 月 14 日 | 參議院不再堅持其修正案 |
| 下一步 | 御准。第一部分在 180 天後生效（第 39 條除外），第二部分由內閣下令生效。 |

## 資料來源

- [LEGISinfo：C-22 法案](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)
- [眾議院 6 月 18 日通過的法案文本](https://www.parl.ca/DocumentViewer/en/45-1/bill/C-22/third-reading)。這份文本不含參議院後來的修改。
- [參議院委員會報告及修正案原文，11 月 26 日](https://sencanada.ca/en/content/sen/chamber/451/journals/107jr_2026-11-26-e)
- [參議院議事錄，12 月 14 日](https://sencanada.ca/en/content/sen/chamber/451/journals/114jr_2026-12-14-e)，含眾議院的回覆
- [參議院辯論紀錄，12 月 14 日](https://sencanada.ca/en/content/sen/chamber/451/debates/114db_2026-12-14-e)
- [Ceiba Law：法案對科技公司的意義](https://ceiba.law/insights/bill-c-22-senate-committee-amendments-tech-industry)
- [Charterpedia：第 8 條](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art8.html)、[第 1 條](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art1.html)、[第 33 條](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art33.html)和[第 52(1) 條](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art521.html)，加拿大司法部（Justice Canada）
- [*R. v. Bykovets*, 2024 SCC 6，案件摘要](https://www.scc-csc.ca/judgments-jugements/cb/2024/40269/)
- [*Council of Canadians with Disabilities*, 2022 SCC 27](https://www.canlii.org/en/ca/scc/doc/2022/2022scc27/2022scc27.html)，關於公益訴訟資格
- [*Reference re Same-Sex Marriage*, 2004 SCC 79](https://www.canlii.org/en/ca/scc/doc/2004/2004scc79/2004scc79.html)，關於法律草案
- [Charterpedia：第 2(b) 條](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art2b.html)和[第 24(1) 條](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art241.html)，加拿大司法部
- [《聯邦法院法》（*Federal Courts Act*）第 18.1 條](https://laws-lois.justice.gc.ca/eng/acts/F-7/section-18.1.html)

以上資料來源均為英文。本翻譯由 AI 完成，未經律師或專業翻譯人員審閱。

## 貼文配圖

圖片版權屬於 Build Canada，在此僅供參考。圖片以 Git LFS 儲存，複製前請先執行 `git lfs install`。

<p>
<img src="assets/build-canada/1.jpg" width="24%" alt="Build Canada：C-22 法案已通過參議院，現正等待御准">
<img src="assets/build-canada/2.jpg" width="24%" alt="Build Canada：C-22 法案的內容">
<img src="assets/build-canada/3.jpg" width="24%" alt="Build Canada：參議院修改中保留與被刪除的部分">
<img src="assets/build-canada/4.jpg" width="24%" alt="Build Canada：Windscribe、Signal 和 Meta 的發言">
</p>

這是摘要和簡化的模型，不構成法律意見。採取行動之前，請先諮詢憲法方面的律師。
