# Le projet de loi C-22 en bref

[TL;DR](README-TLDR.md) | [English](README.md) | [Español](README.es.md) | **Français** | [한국어](README.ko.md) | [繁體中文](README.zh-Hant.md) | [简体中文](README.zh.md)

Un bref aperçu, avec sources, du projet de loi C-22 du Canada, la *Loi de 2026 sur l’accès légal* (*Lawful Access Act, 2026*). Il part de deux publications sur X et les vérifie à l’aide des documents du Parlement. Il comprend aussi un [modèle Lean 4](#le-modèle-lean) du projet de loi et des critères constitutionnels qu’un tribunal appliquerait.

**État de la situation au 16 décembre 2026 :** adopté par les deux chambres, [en attente de la sanction royale](https://www.parl.ca/legisinfo/fr/projet-de-loi/45-1/c-22). Il n’est pas encore une loi.

## Les deux publications

> Le controversé projet de loi C-22 a franchi le Sénat et attend la sanction royale.
>
> Dans 180 jours, les fournisseurs devront commencer à stocker jusqu’à 6 mois de métadonnées sur les utilisateurs. À l’ère des cyberattaques alimentées par l’IA, cela place une cible dans le dos des Canadiens.
>
> Des entreprises ont dit aux sénateurs qu’elles pourraient partir.

[Build Canada, 15 décembre 2026](https://x.com/buildcanada/status/2132897896316194874) (traduction)

> C’est une énorme honte pour le Canada d’être aussi à courte vue

[Tobi Lütke, chef de la direction de Shopify, 16 décembre 2026 (UTC)](https://x.com/tobi/status/2133038061227503659), citant la publication ci-dessus (traduction)

## Ce que fait le projet de loi

**Partie 1 : accès de la police et du Service canadien du renseignement de sécurité (SCRS) aux données**

- La police peut exiger d’un fournisseur de télécommunications qu’il confirme s’il offre un service à une personne, à un compte ou à un identifiant. Il faut pour cela des motifs raisonnables de soupçonner une infraction, mais aucun juge n’intervient.
- Le SCRS peut aussi demander une réponse par oui ou non. L’article 20.22 n’a pas de critère de soupçon distinct.
  Il s’exerce dans le cadre du mandat du SCRS prévu à l’[article 12](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-12.html)
  et à l’[article 16](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-16.html).
  L’article 12 limite la collecte aux informations strictement nécessaires pour enquêter sur des menaces soupçonnées
  pour des motifs raisonnables. L’article 16 porte sur l’assistance pour recueillir du renseignement étranger.
- Un juge ou un juge de paix peut ordonner à toute personne qui fournit des services au public de communiquer des renseignements sur les abonnés, comme le nom, l’adresse, le courriel, les numéros de compte et les identifiants d’appareil. Le critère est aussi celui des motifs raisonnables de soupçonner.

**Partie 2 : obligations des fournisseurs de services électroniques** (la *Loi sur le soutien en matière d’accès autorisé à de l’information*, *Supporting Authorized Access to Information Act*)

- Le gouverneur en conseil (le Cabinet) peut prendre des règlements qui obligent les « fournisseurs principaux » à mettre en place des capacités d’accès et à conserver des catégories de métadonnées pendant au plus six mois.
- Le ministre de la Sécurité publique peut imposer les mêmes obligations à tout fournisseur de services électroniques par arrêté. Un arrêté dure deux ans au plus et exige l’approbation du commissaire au renseignement.
- Un fournisseur ne doit pas divulguer un arrêté, son contenu ni l’invitation du ministre à formuler des commentaires à son sujet, sauf si la Loi, l’arrêté, le ministre ou la *Loi sur la preuve au Canada* (*Canada Evidence Act*) le permet. Cette interdiction n’a pas de date de fin.
  Sur demande, le ministre doit permettre la divulgation à un organisme de réglementation si l’information est pertinente pour son travail. Le ministre peut fixer des conditions (paragraphe 15(2)).
- La sanction administrative pécuniaire maximale habituelle est de 50 000 $ pour un particulier et de 250 000 $ pour toute
  autre personne. Chaque jour compte comme une violation distincte selon le paragraphe 29(3). Le manquement à un accord de
  conformité peut doubler la sanction. Certaines infractions, comme la divulgation d’un arrêté, peuvent plutôt
  mener à des poursuites. Les amendes peuvent atteindre 100 000 $ et 500 000 $ respectivement, pour chaque jour.

**Limites de la partie 2**

- Les règlements ne peuvent pas exiger de données qui révèlent le contenu des messages, l’historique de navigation Web ou les activités sur les médias sociaux. Nous supposons que ces exclusions s’appliquent aussi aux arrêtés. Nous supposons que seul le Cabinet doit conclure que chaque catégorie et toutes ses parties sont essentielles. Ces deux lectures sont débattues.
- Les règles de conservation et de capacités ne permettent pas, en elles-mêmes, à la police ou au SCRS de consulter des renseignements personnels. Il faut pour cela un pouvoir légal distinct. Les inspecteurs qui vérifient la conformité peuvent examiner les données électroniques d’un fournisseur (article 20).
- Un fournisseur n’a pas à déchiffrer des données qu’un utilisateur a chiffrées, sauf s’il a fourni le chiffrement et détient les moyens de le déchiffrer.
- Un fournisseur n’a pas à se conformer si cela introduirait une « vulnérabilité systémique ». La définition exclut les risques qui concernent seulement des personnes déjà visées par un mandat ou une autorisation semblable.

## Vérification des affirmations

| Affirmation de Build Canada | Résultat | Ce que disent les documents |
| --- | --- | --- |
| Le projet de loi a franchi le Sénat et attend la sanction royale | Exact | Le Sénat a accepté la réponse de la Chambre des communes le 14 décembre. |
| « Dans 180 jours, les fournisseurs devront commencer à stocker » des métadonnées | **Ce n’est pas ce que dit le texte** | Le délai de 180 jours s’applique à la partie 1 (article 40 du projet de loi). La conservation des métadonnées relève de la partie 2, qui entre en vigueur à une date que choisit le Cabinet (article 47 du projet de loi). Il faut ensuite un règlement ou un arrêté ministériel. La liste des fournisseurs principaux est encore vide dans le texte adopté par la Chambre. |
| Jusqu’à 6 mois de métadonnées | Exact, comme maximum | Voir l’alinéa 5(2)d) de la nouvelle Loi. |
| On ne peut plus ordonner aux fournisseurs d’installer des outils de surveillance | En grande partie exact | Le mot « installation » a été retiré de l’alinéa 5(2)b). Le pouvoir sur l’« utilisation, l’exploitation, la gestion » des appareils demeure, tout comme le pouvoir d’exiger des capacités techniques. |
| Le rapport annuel au Parlement a été supprimé | Exact, mais limité | Le rapport supprimé portait sur les ordonnances de communication de renseignements sur les abonnés et sur les saisies d’urgence sans ordonnance. Un autre rapport public annuel sur les arrêtés ministériels demeure (article 49). |
| Des entreprises ont dit qu’elles pourraient partir | Étayé pour Signal | [Michael Geist](https://www.michaelgeist.ca/2026/12/i-obviously-believe-it-can-senate-passes-bill-c-22-after-rejecting-an-encryption-safeguard-as-both-unnecessary-and-harmful-to-lawful-access/) rapporte que Signal a dit aux deux comités qu’elle partirait plutôt que de compromettre son service. Nous n’avons pas vérifié séparément les autres entreprises. |

## Ce qu’il est advenu des modifications du Sénat

| Modification | Résultat |
| --- | --- |
| Retirer le pouvoir d’exiger l’*installation* d’appareils | Retenue |
| Comité consultatif, que le ministre doit consulter au sujet d’un arrêté si le fournisseur le demande | Retenue |
| Le ministre peut consulter le comité avant de recommander des règlements (4(b)(vii)) | Retenue |
| Le secret vise aussi l’information sur les consultations du comité (4(e)(i)) | Retenue |
| La « vulnérabilité systémique » vise aussi l’*altération* des données et ne renvoie plus aux normes techniques internationales | Retenue |
| Les formulaires d’ordonnance de communication de renseignements sur les abonnés doivent préciser les renseignements recherchés, comme le projet de loi l’exigeait déjà | Retenue |
| Le ministre doit soupeser l’intérêt public à divulguer un arrêté | Retenue |
| Préciser que le contournement ou l’affaiblissement des protections électroniques crée une vulnérabilité systémique, s’il crée un risque crédible | Rejetée |
| *Chaque obligation* doit être nécessaire et proportionnée | Remplacée. Un arrêté ministériel *dans son ensemble* doit respecter le critère. Les règlements n’ont pas de critère explicite de ce genre. |
| Rapport annuel sur les ordonnances de communication de renseignements sur les abonnés et sur les saisies d’urgence | Rejetée |

## Est-ce légal? Peut-on le contester?

**Est-ce constitutionnel?** Aucun tribunal ne s’est prononcé. Une loi est considérée comme valide tant qu’un tribunal ne dit pas le contraire. La plus grande question ouverte est de savoir si forcer une *entreprise* à conserver des données constitue une fouille, une perquisition ou une saisie par l’*État*. Nous n’avons trouvé aucune décision d’une cour d’appel canadienne sur ce point.

**Peut-on poursuivre le gouvernement fédéral à ce sujet?** Oui, après la sanction royale. Le paragraphe 52(1) de la *Loi constitutionnelle de 1982* prévoit que toute règle de droit incompatible avec la Constitution est inopérante, dans la mesure de cette incompatibilité. La contestation de dispositions précises a de réelles chances de réussir. L’invalidation de toute la loi est beaucoup moins probable.

### Quelles dispositions sont les plus exposées

| Mesure | Principal argument contre | Principal argument pour | Notre évaluation du risque |
| --- | --- | --- | --- |
| Conservation des métadonnées | Article 8 de la *Charte canadienne des droits et libertés* (fouilles, perquisitions ou saisies abusives) : elle peut viser des données de personnes qui ne sont soupçonnées de rien, sans juge. Dans *Bykovets* (2024), la Cour a jugé qu’une demande de la police visant une adresse IP était une fouille. Les parties qui contestent soutiennent que la loi force le fournisseur à agir pour l’État. La question de savoir si le stockage forcé constitue une fouille ou une saisie est contestée. | Une entreprise conserve les données, et non l’État. La police a quand même besoin d’un pouvoir légal distinct pour les obtenir. | Le plus élevé, si les règles sont larges |
| Le secret des arrêtés | Alinéa 2b) (liberté d’expression) : l’interdiction n’a pas de date de fin et vise même l’invitation à formuler des commentaires. L’[énoncé concernant la Charte](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html) du gouvernement dit que ce droit est mis en jeu. | Article 1 (limites raisonnables) : elle protège les méthodes policières, et le ministre doit soupeser l’intérêt public à la divulgation. | Moyen |
| Demandes de confirmation de la police et du SCRS | Article 8 : aucun juge ne les approuve d’avance. L’article 20.22 de la *Loi sur le SCRS* n’ajoute aucun critère de soupçon propre aux limites des articles 12 et 16. | Elles donnent un seul renseignement de base, et le fournisseur peut demander à un juge de les annuler. | Moyen |
| Saisie d’urgence de renseignements sur les abonnés | Article 8 : il n’y a pas d’ordonnance d’un juge, et l’article n’exige pas d’avis après coup. | Les tribunaux acceptent depuis longtemps les perquisitions d’urgence, et les conditions d’une ordonnance doivent exister. | Moyen |
| Ordonnance de communication de renseignements sur les abonnés | Article 8 : le soupçon est un critère plus bas que les « motifs raisonnables de croire » habituels. | Un juge l’approuve, et les tribunaux ont accepté le critère du soupçon pour certaines fouilles. | Plus faible |
| Partie 2 dans son ensemble | Partage des compétences : elle réglemente des entreprises locales, ce qui relève habituellement des provinces. | Le droit criminel et les télécommunications sont de compétence fédérale. | Plus faible |

Ce classement est une opinion, et non un résultat de Lean. L’énoncé concernant la Charte du gouvernement, d’avril 2026, ne mentionne pas du tout les métadonnées ni la conservation.

### Qui peut poursuivre, où et quand

- **Maintenant :** personne ne peut demander à un tribunal d’invalider le projet de loi, car il n’est pas encore une loi. Le Cabinet fédéral peut soumettre la question à la Cour suprême par renvoi pour avis, et le cabinet d’une province peut la soumettre à sa propre cour d’appel.
- **Après la sanction royale :** une personne ou une entreprise dont les propres droits sont touchés peut poursuivre le procureur général du Canada, habituellement devant une cour supérieure provinciale. Un groupe d’intérêt public peut aussi poursuivre si le tribunal lui reconnaît la qualité pour agir dans l’intérêt public. Une entreprise n’est pas titulaire des droits à la vie privée de ses clients. Dans *Rogers* ([2016 ONSC 70, résumé](https://www.blg.com/en/insights/2016/01/production-order-challenge-results-in-recognition-of-duty-to-assert-consumer-privacy-rights)), un juge de première instance de l’Ontario a permis à Rogers et à Telus de faire valoir ces droits contre des ordonnances de communication de documents.
- **Le principal obstacle est le moment.** La conservation n’a encore ni règlement ni arrêté, de sorte que le gouvernement peut soutenir qu’une action est prématurée. Le dossier se renforce lorsqu’un règlement ou un arrêté existe.
- **Après une demande de confirmation :** un fournisseur peut présenter une demande par écrit dans les cinq jours ouvrables
  suivant sa réception. Pour une demande de la police, il doit en aviser l’agent avant l’échéance de la réponse et
  saisir un juge du district de réception. Pour le SCRS, il doit saisir la Cour fédérale
  avant l’échéance de la réponse. Il doit d’abord aviser un employé du SCRS et le juge, au moyen du formulaire 0.2
  pour le juge.
- **Après un règlement ou un arrêté :** la Cour fédérale peut en faire le contrôle judiciaire. Elle peut annuler un règlement ou un arrêté défectueux tandis que la loi demeure. Pour un arrêté ou une décision, le délai habituel est de 30 jours après la communication, sous réserve d’une prorogation. L’article 17 exige aussi qu’un fournisseur donne au ministre un avis écrit, avec copie de l’avis de demande, au moins 15 jours francs avant le dépôt.
  Selon l’[article 27 de la *Loi d’interprétation*](https://laws-lois.justice.gc.ca/PDF/I-21.pdf),
  ni le jour de l’avis ni le jour du dépôt ne comptent dans ces 15 jours. Si la décision arrive
  le jour 0 et que le dépôt est dû le jour 30, l’avis est dû au plus tard le jour 14. La question de savoir si ces règles visent
  un règlement est distincte.
- **Dans une affaire criminelle :** une personne accusée peut contester un pouvoir de la partie 1 qui a produit une preuve
  contre elle ou une règle de la partie 2 qu’on l’accuse d’avoir enfreinte. Elle peut aussi contester une règle de la partie 2
  liée à la façon dont la preuve a été obtenue. Pour faire écarter la preuve, il faut une atteinte à ses propres droits.
  Dans [*Big M*](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/43/1/document.do), la Cour a dit que toute personne accusée peut contester la loi sur laquelle repose l’accusation.
  Un fournisseur peut contester une demande de confirmation de la police s’il est accusé d’y avoir désobéi sans excuse légitime. L’amende maximale est de 5 000 $ (article 487.0197 du *Code criminel*).
- **La réponse du Parlement :** le projet de loi n’invoque pas la disposition de dérogation (*notwithstanding clause*, article 33). Le Parlement pourrait l’invoquer plus tard pour maintenir la loi en vigueur malgré l’article 2 ou l’article 8, pour des périodes de cinq ans.
  Dans [*Commission scolaire English-Montréal*](https://www.scc-csc.ca/judgments-jugements/cb/2026/41231/), quatre juges sur sept ont dit qu’un tribunal peut quand même déclarer une atteinte à la Charte sans suspendre l’effet de la loi. La Cour n’a pas fait une telle déclaration dans cette affaire.

Nous n’avons trouvé aucune poursuite au 16 décembre 2026. OpenMedia a dit à [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/) qu’elle « cherchera à appuyer une contestation judiciaire » (traduction).

## Le modèle Lean

[Lean](https://lean-lang.org) vérifie si une conclusion découle d’un ensemble d’hypothèses.
Il ne peut pas vérifier que les hypothèses sont vraies, ni prédire ce que fera un juge.
Par exemple, le projet de loi laisse au Cabinet le choix de la date de début de la partie 2. Lean vérifie deux
exemples. Dans le premier, aucun fournisseur n’a à stocker de données le jour 180. Dans le second, un fournisseur doit le faire.

### Comment lire les résultats

**Qu’est-ce qui est prouvé?** Le début à 180 jours de la partie 1 ne nous dit pas quand le stockage commence.
Lean vérifie aussi ce qui arrive si un tribunal accepte l’argument de l’une ou l’autre partie sur la vie privée.

**Qu’est-ce qui est supposé?** Imaginez qu’un fournisseur doive conserver des adresses IP pendant six mois. Les données
restent dans l’entreprise. La règle ne donne à la police aucun pouvoir de les lire. Supposez que le but est
l’enquête, que les utilisateurs perdent le contrôle et que la règle vise beaucoup de personnes qui ne sont soupçonnées de rien.
Supposez que le fournisseur supprimerait autrement les données plus tôt.
Supposez aussi que le gouvernement ne réussit pas à justifier la limite.

**Que doit décider un tribunal?** L’article 8 protège les personnes contre les fouilles, les perquisitions
et les saisies abusives. Le stockage de données constitue-t-il une atteinte de l’État à la vie privée? Les décisions
suivantes expliquent pourquoi la réponse compte.

- [Spencer] a traité comme une fouille une demande de la police qui reliait une personne à une activité anonyme en ligne.
- [Bykovets] est arrivé à ce résultat pour une demande de la police visant une adresse IP.
- [Reeves] a jugé que la prise d’un ordinateur enlevait le contrôle de ses données, même avant que la police les lise.

Les trois exemples supposent que les utilisateurs peuvent raisonnablement s’attendre au respect de leur vie privée à l’égard des données stockées.
Dans les deux exemples gagnants, le tribunal accepte l’argument de *Reeves* sur la perte de contrôle.
Il conclut aussi que la règle vise trop de personnes pour être raisonnable.
Dans l’exemple perdant, le tribunal ne voit aucune intrusion de l’État quand seul le fournisseur stocke les données.
La police a quand même besoin d’une autorisation distincte pour les obtenir.

Il y a deux autres arguments pour les utilisateurs. *Broyles* et *Buhay* demandent si un particulier
aurait agi de la même façon sans la participation de l’État. *Eldridge* explique quand la
Charte s’applique à un organisme privé qui met en œuvre un programme gouvernemental.
[ABlawg](https://ablawg.ca/2026/10/19/decrypting-bill-c-22-part-2-keeping-tabs-c-22-and-the-year-now-half-year-of-metadata-retention/)
soutient que le stockage forcé fait agir les fournisseurs pour l’État. C’est un commentaire.
*Dyment* portait sur une prise sans consentement. *McKinlay* a traité la production obligatoire
de documents comme une saisie. Appliquer l’un ou l’autre argument au seul stockage est contesté.

*Collins* demande si une fouille était autorisée, si la loi était raisonnable et si
la fouille a été menée de façon raisonnable. Ici, nous supposons une exécution correcte et nous mettons la loi à l’épreuve.
*Goodwin* explique comment un tribunal soupèse le but, la fiabilité et les garanties d’une fouille.
*Chehil* porte sur les fausses alertes d’une méthode de fouille. Une règle peut viser beaucoup de personnes même si elle ne commet aucune erreur.
*Tse* a conclu qu’une loi sur l’écoute électronique d’urgence manquait de reddition de comptes, y compris l’avis après coup.
Appliquer ce raisonnement aux saisies d’urgence ou aux arrêtés secrets est une hypothèse de plus.
Dans *Wakeling*, trois juges n’ont vu aucun besoin d’un avis distinct sur le partage quand les personnes avaient déjà reçu un avis de l’écoute électronique. Le gouvernement pourrait soutenir que d’autres garanties suffisent aussi ici.

L’article 1 permet au gouvernement de défendre une limite à un droit. *Oakes* exige un objectif important
et un moyen proportionné de l’atteindre. Un tribunal soupèse la preuve. Quand aucune partie ne
prouve un point, la partie qui devait le prouver perd ce point.

| Théorème | Ce que Lean vérifie |
| --- | --- |
| `post_claim_does_not_follow` | Faire commencer la partie 1 le jour 180 n’oblige pas le stockage à commencer alors. |
| `retention_by_day_180_is_possible` | Le Cabinet peut exiger le stockage dès le jour 180. |
| `expired_order_requires_nothing` | Un arrêté expiré cesse d’exiger le stockage. |
| `government_must_justify_iff` | Pour cinq pouvoirs sur sept, le gouvernement doit justifier toute fouille. |
| `subscriber_burden` | La partie qui conteste doit démontrer qu’une loi de fouille approuvée par un juge est abusive. |
| `subscriber_defect` | Une fouille approuvée par un juge viole l’article 8 si le tribunal conclut à trop de fausses alertes. |
| `confirmation_open` | Le modèle ne tranche pas si une demande de la police pour une réponse par oui ou non est une fouille. |
| `capability_open` | Le modèle ne tranche pas si exiger des outils d’accès viole l’article 8. |
| `premises_do_not_decide` | Avec les mêmes faits sur le stockage, la partie qui conteste peut gagner contre la loi, gagner contre le règlement seulement ou perdre les deux contestations. |
| `retention_win_requires_duty` | Le modèle exige une obligation contraignante pour que la partie qui conteste gagne contre le stockage réel. |

Cinq mesures n’ont pas d’approbation individuelle. Ce sont les demandes de la police et du SCRS,
la saisie d’urgence, le stockage et les outils d’accès. La partie qui conteste doit d’abord établir qu’il y a une fouille.

### Autres droits et réparations

L’alinéa 2b) protège l’expression. Un fournisseur peut quand même faire face à des limites si la permission de parler
est assortie de conditions. L’article 7 protège la vie, la liberté et la sécurité de la personne. Le modèle
demande si une loi porte atteinte à l’un d’eux sans raison liée, si elle va trop loin quant aux personnes visées ou si
elle cause un préjudice totalement disproportionné à son objectif. L’article 11 donne aux personnes accusées d’une
infraction des protections comme un procès équitable. Un tribunal décide si un processus administratif
est de nature criminelle en substance ou comporte une conséquence véritablement punitive.

Le paragraphe 24(1) permet à un tribunal d’accorder à une personne une réparation convenable et juste en cas d’atteinte à ses droits.
Le paragraphe 24(2) exige d’écarter la preuve liée à une atteinte si son utilisation
était susceptible de déconsidérer l’administration de la justice. *Grant* demande quelle était la gravité de la conduite, quel effet elle a eu sur
la personne accusée et à quel point il importe pour la société que l’affaire soit jugée au fond.

L’article 33 permet au Parlement de déroger temporairement à l’article 2 ou aux articles 7 à 15. Il ne peut pas
donner au Parlement un pouvoir qui appartient à une province. Une règle sur une matière provinciale
peut quand même tenir si elle est assez étroitement liée à une loi fédérale valide.

| Théorème | Ce que Lean vérifie |
| --- | --- |
| `conditional_permission_can_limit` | La permission de parler peut laisser une publication interdite. |
| `different_proceedings` | L’article 11 vise la poursuite criminelle, mais peut laisser de côté une sanction civile. |
| `part_two_exclusion_possible` | Un utilisateur accusé peut faire écarter une preuve si elle est étroitement liée à une atteinte à ses droits et que son utilisation déconsidérerait la justice. |
| `ancillary_validity` | Une loi fédérale peut viser une matière provinciale étroitement liée. |
| `federalism_survives` | Une dérogation ne peut pas corriger l’absence de compétence fédérale. |
| `notice_window` | Avec les deux délais habituels, le fournisseur doit donner l’avis au plus tard le jour 14. |
| `unbalanced_disclosure` | En contrôle judiciaire, une décision de divulgation échoue si le ministre a omis la mise en balance des intérêts exigée. |
| `regulation_alone_falls` | Dans un exemple, une règle de sept mois excède la Loi tandis que le pouvoir d’exiger six mois tient. |
| `charter_regulation_falls` | Dans un exemple, une règle de six mois respecte la Loi mais viole la Charte. La Loi tient. |
| `tailored_first` | Le modèle exclut l’invalidation de toute la loi si le tribunal juge qu’une réparation plus étroite convient. |

### Portée et sources

Le modèle met à l’épreuve la loi qui permet le stockage d’une catégorie permise. Il met à l’épreuve le règlement
réel séparément, sur les mêmes faits. Le modèle permet le contrôle d’un règlement ou d’un arrêté une fois
pris, même avant qu’il s’applique, si le différend est mûr. Une décision de divulgation ultérieure a
son propre contrôle. Chaque cas met à l’épreuve une seule cible. Nous laissons de côté le secret sur les exemptions prévues aux alinéas 14a) et e).
Les tribunaux tranchent eux-mêmes les questions constitutionnelles. Nous supposons un contrôle ordinaire selon la norme du raisonnable pour les autres questions et une erreur assez grave pour justifier une réparation.
Le tribunal décide si la Loi elle-même exige la limite ou si un fonctionnaire l’a choisie. Nous comptons les jours civils sans ajustement pour les jours fériés et nous utilisons un
plafond de 731 jours pour deux ans. Nous laissons de côté les inspections, les demandes étrangères, l’accès du public aux instances
judiciaires et un examen complet de la présomption d’innocence prévue à l’alinéa 11d).

[Bill.lean](C22/Bill.lean) consigne le texte. [Analysis.lean](C22/Analysis.lean) donne
les exemples. [Authorities.lean](C22/Authorities.lean) énumère les décisions et les vérifications des sources.
Nous avons utilisé le résumé de l’affaire de la Cour pour le vote dans *Commission scolaire English-Montréal*.
Nous avons vérifié les passages pertinents dans les jugements, sauf le critère de *Wigglesworth*.
Cette affaire explique quand une sanction compte comme une peine pour l’article 11. Nous avons vérifié ce
critère au moyen de [Charterpedia][s11].
D’autres résumés utiles comprennent le [résumé de l’affaire sur l’écoute électronique] et le [résumé de la Cour] sur
la façon dont une province peut demander l’avis de sa cour d’appel.

Pour exécuter les preuves et la [vérification](C22/Audit.lean), installez
[elan](https://github.com/leanprover/elan) et exécutez `lake build`. Exécutez ensuite `lake env leanchecker C22 C22.Audit` pour revérifier les preuves enregistrées.
La vérification du [paquet](C22/) rejette les axiomes locaux, les usages de `sorry` et les déclarations non sûres (*unsafe*), partielles ou opaques dans les modules importés.
Elle permet les outils de construction propres à Lean. Elle examine les déclarations enregistrées, donc elle ne peut pas examiner les exemples écartés.
La vérification seule peut laisser passer une preuve falsifiée. Aucune des deux vérifications ne confirme la loi ni les hypothèses.
Seuls `propext`, `Quot.sound` et `Classical.choice` de Lean sont permis comme hypothèses de base.

Trois réviseurs d’IA ont trouvé des erreurs dans des versions antérieures. Ces erreurs ont été corrigées.
Aucun avocat ne l’a révisé.

[s11]: https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art11.html
[Spencer]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/14233/1/document.do
[Bykovets]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/20302/1/document.do
[Reeves]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/17405/1/document.do
[résumé de l’affaire sur l’écoute électronique]: https://files.slaw.ca/cases/tse_2012-09-26.pdf
[résumé de la Cour]: https://www.scc-csc.ca/judgments-jugements/cb/2023/40195/

## Les deux camps

**Les partisans** disent que les enquêtes s’enlisent lorsque les fournisseurs ne peuvent pas répondre à une ordonnance du tribunal ou que les données ont déjà disparu. Ils disent aussi que la partie 2 ne donne aucun nouvel accès à elle seule.

**Les détracteurs** disent que les métadonnées conservées sont une cible pour les attaquants, que les arrêtés secrets minent la confiance et que les coûts poussent les entreprises à quitter le Canada. Le comité sénatorial a appuyé la modernisation de l’accès légal, mais il a aussi consigné des « préoccupations importantes » (traduction) au sujet de la vie privée, de la cybersécurité et de la compétitivité.

## Chronologie (2026)

| Date | Événement |
| --- | --- |
| 12 mars | Dépôt à la Chambre des communes |
| 18 juin | Adopté par la Chambre, avec amendements |
| 26 novembre | Le comité sénatorial fait rapport du projet de loi avec amendements |
| 3 décembre | Adopté par le Sénat, 58 voix contre 6, avec 3 abstentions |
| 9 décembre | La Chambre accepte huit éléments, en modifie un et rejette les autres |
| 14 décembre | Le Sénat n’insiste pas sur ses amendements |
| Prochaine étape | Sanction royale. La partie 1 entre en vigueur 180 jours plus tard, sauf l’article 39 du projet de loi. La partie 2 entre en vigueur par décret du Cabinet. |

## Sources

- [LEGISinfo : projet de loi C-22](https://www.parl.ca/legisinfo/fr/projet-de-loi/45-1/c-22)
- [Texte du projet de loi adopté par la Chambre, 18 juin](https://www.parl.ca/DocumentViewer/fr/45-1/projet-loi/C-22/troisieme-lecture). Ce texte ne comprend pas les modifications ultérieures du Sénat.
- [Rapport du comité sénatorial avec le texte des amendements, 26 novembre](https://sencanada.ca/fr/content/sen/chamber/451/journals/107jr_2026-11-26-f)
- [Journaux du Sénat, 14 décembre](https://sencanada.ca/fr/content/sen/chamber/451/journals/114jr_2026-12-14-f), avec la réponse de la Chambre
- [Débats du Sénat, 14 décembre](https://sencanada.ca/fr/content/sen/chamber/451/debates/114db_2026-12-14-f)
- [Ceiba Law : ce que le projet de loi signifie pour les entreprises technologiques](https://ceiba.law/insights/bill-c-22-senate-committee-amendments-tech-industry)
- [Charterpedia : article 8](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art8.html), [article 1](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art1.html), [article 33](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art33.html) et [paragraphe 52(1)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art521.html), Justice Canada
- [*R. c. Bykovets*, 2024 CSC 6, résumé de l’affaire](https://www.scc-csc.ca/fr/judgments-jugements/cb/2024/40269/)
- [*Conseil des Canadiens avec déficiences*, 2022 CSC 27](https://www.canlii.org/en/ca/scc/doc/2022/2022scc27/2022scc27.html), sur la qualité pour agir dans l’intérêt public
- [*Renvoi relatif au mariage entre personnes du même sexe*, 2004 CSC 79](https://www.canlii.org/en/ca/scc/doc/2004/2004scc79/2004scc79.html), sur un projet de loi
- [Charterpedia : alinéa 2b)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art2b.html) et [paragraphe 24(1)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art241.html), Justice Canada
- [*Loi sur les Cours fédérales*, article 18.1](https://laws-lois.justice.gc.ca/eng/acts/F-7/section-18.1.html)

L’énoncé concernant la Charte et les sources de Ceiba Law, de Charterpedia, de CanLII et de la *Loi sur les Cours fédérales* sont en anglais. Cette traduction a été faite par IA et n’a été révisée ni par un avocat ni par un traducteur professionnel.

## Images de la publication

Les images sont © Build Canada et sont conservées ici à titre de référence. Elles sont stockées avec Git LFS, alors exécutez `git lfs install` avant de cloner.

<p>
<img src="assets/build-canada/1.jpg" width="24%" alt="Build Canada : le projet de loi C-22 a franchi le Sénat et attend maintenant la sanction royale">
<img src="assets/build-canada/2.jpg" width="24%" alt="Build Canada : ce que fait le projet de loi C-22">
<img src="assets/build-canada/3.jpg" width="24%" alt="Build Canada : modifications du Sénat retenues et rejetées">
<img src="assets/build-canada/4.jpg" width="24%" alt="Build Canada : citations de Windscribe, Signal et Meta">
</p>

Ceci est un résumé et un modèle simplifié, et non un avis juridique. Consultez un avocat spécialisé en droit constitutionnel avant d’agir sur la base de ce texte.
