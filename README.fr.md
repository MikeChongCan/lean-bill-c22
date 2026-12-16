# Le projet de loi C-22 en bref

[English](README.md) | [Español](README.es.md) | **Français** | [繁體中文](README.zh-Hant.md) | [简体中文](README.zh.md)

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
- Un juge ou un juge de paix peut ordonner à toute personne qui fournit des services au public de communiquer des renseignements sur les abonnés, comme le nom, l’adresse, le courriel, les numéros de compte et les identifiants d’appareil. Le critère est aussi celui des motifs raisonnables de soupçonner.

**Partie 2 : obligations des fournisseurs de services électroniques** (la *Loi sur le soutien en matière d’accès autorisé à de l’information*, *Supporting Authorized Access to Information Act*)

- Le gouverneur en conseil (le Cabinet) peut prendre des règlements qui obligent les « fournisseurs principaux » à mettre en place des capacités d’accès et à conserver des catégories de métadonnées pendant au plus six mois.
- Le ministre de la Sécurité publique peut imposer les mêmes obligations à tout fournisseur de services électroniques par arrêté. Un arrêté dure deux ans au plus et exige l’approbation du commissaire au renseignement.
- Un fournisseur ne doit pas divulguer un arrêté, son contenu ni l’invitation du ministre à formuler des commentaires à son sujet, sauf si la Loi, l’arrêté, le ministre ou la *Loi sur la preuve au Canada* (*Canada Evidence Act*) le permet. Cette interdiction n’a pas de date de fin.
- La sanction administrative pécuniaire maximale habituelle est de 50 000 $ pour un particulier et de 250 000 $ pour toute autre personne. Certaines infractions, comme la divulgation d’un arrêté, peuvent plutôt faire l’objet de poursuites : les amendes peuvent atteindre 100 000 $ et 500 000 $, pour chaque jour.

**Limites de la partie 2**

- Les règles de conservation ne peuvent pas exiger de données qui révèlent le contenu des messages, l’historique de navigation Web ou les activités sur les médias sociaux.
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
| Conservation des métadonnées | Article 8 de la *Charte canadienne des droits et libertés* (fouilles, perquisitions ou saisies abusives) : elle peut viser des données de personnes qui ne sont soupçonnées de rien, sans juge. Dans *Bykovets* (2024), la Cour suprême a protégé même une adresse IP. | Une entreprise conserve les données, et non l’État. La police a quand même besoin d’un pouvoir légal distinct pour les obtenir. | Le plus élevé, si les règles sont larges |
| Le secret des arrêtés | Alinéa 2b) (liberté d’expression) : l’interdiction n’a pas de date de fin et vise même l’invitation à formuler des commentaires. L’[énoncé concernant la Charte](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html) du gouvernement dit que ce droit est mis en jeu. | Article 1 (limites raisonnables) : elle protège les méthodes policières, et le ministre doit soupeser l’intérêt public à la divulgation. | Moyen |
| Demandes de confirmation de la police et du SCRS | Article 8 : aucun juge ne les approuve d’avance. La version du SCRS n’a pas de critère de soupçon exprès. | Elles donnent un seul renseignement de base, et le fournisseur peut demander à un juge de les annuler. | Moyen |
| Saisie d’urgence de renseignements sur les abonnés | Article 8 : il n’y a pas d’ordonnance d’un juge, et l’article n’exige pas d’avis après coup. | Les tribunaux acceptent depuis longtemps les perquisitions d’urgence, et les conditions d’une ordonnance doivent exister. | Moyen |
| Ordonnance de communication de renseignements sur les abonnés | Article 8 : le soupçon est un critère plus bas que les « motifs raisonnables de croire » habituels. | Un juge l’approuve, et les tribunaux ont accepté le critère du soupçon pour certaines fouilles. | Plus faible |
| Partie 2 dans son ensemble | Partage des compétences : elle réglemente des entreprises locales, ce qui relève habituellement des provinces. | Le droit criminel et les télécommunications sont de compétence fédérale. | Plus faible |

Ce classement est une opinion, et non un résultat de Lean. L’énoncé concernant la Charte du gouvernement, d’avril 2026, ne mentionne pas du tout les métadonnées ni la conservation.

### Qui peut poursuivre, où et quand

- **Maintenant :** personne ne peut demander à un tribunal d’invalider le projet de loi, car il n’est pas encore une loi. Le Cabinet fédéral peut soumettre la question à la Cour suprême par renvoi pour avis, et le cabinet d’une province peut la soumettre à sa propre cour d’appel.
- **Après la sanction royale :** une personne ou une entreprise dont les propres droits sont touchés peut poursuivre le procureur général du Canada, habituellement devant une cour supérieure provinciale. Un groupe d’intérêt public peut aussi poursuivre si le tribunal lui reconnaît la qualité pour agir dans l’intérêt public. Une entreprise ne peut pas simplement invoquer les droits à la vie privée de ses clients.
- **Le principal obstacle est le moment.** La conservation n’a encore ni règlement ni arrêté, de sorte que le gouvernement peut soutenir qu’une action est prématurée. Le dossier se renforce lorsqu’un règlement ou un arrêté existe.
- **Après un règlement ou un arrêté :** la Cour fédérale peut en faire le contrôle judiciaire. Elle peut annuler un règlement ou un arrêté défectueux tandis que la loi demeure. Le délai normal pour demander le contrôle d’une décision est de 30 jours, et le fournisseur doit aussi donner au ministre un avis écrit, avec copie de la demande, au moins 15 jours avant de la déposer (article 17 de la nouvelle Loi).
- **Dans une affaire criminelle :** une personne accusée peut contester le pouvoir qui a produit la preuve. Pour faire écarter la preuve, elle doit démontrer une atteinte à ses propres droits.
- **La réponse du Parlement :** le projet de loi n’invoque pas la disposition de dérogation (*notwithstanding clause*, article 33). Le Parlement pourrait l’invoquer plus tard pour maintenir la loi en vigueur malgré l’article 2 ou l’article 8, pour des périodes de cinq ans.

Nous n’avons trouvé aucune poursuite au 16 décembre 2026. OpenMedia a dit à [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/) qu’elle « cherchera à appuyer une contestation judiciaire » (traduction).

## Le modèle Lean

[Lean](https://lean-lang.org) vérifie que chaque conclusion découle de ses hypothèses. Il ne peut pas vérifier que les hypothèses sont vraies, ni prédire ce que fera un juge. Le modèle garde donc séparés : le texte du projet de loi, les critères juridiques, quelques prémisses énoncées et les constatations que seul un tribunal peut faire.

| Fichier | Contenu |
| --- | --- |
| [`C22/Bill.lean`](C22/Bill.lean) | Dates d’entrée en vigueur, règles de conservation, arrêtés, exemptions et garanties, par article du projet de loi |
| [`C22/Constitution.lean`](C22/Constitution.lean) | Articles 1, 2b) et 8 de la *Charte*, compétences fédérales, paragraphe 52(1), qui doit prouver quoi |
| [`C22/Challenge.lean`](C22/Challenge.lean) | Qui peut poursuivre, par quelle voie et quand |
| [`C22/Analysis.lean`](C22/Analysis.lean) | Les théorèmes |
| [`C22/Audit.lean`](C22/Audit.lean) | Fait échouer la compilation si un théorème ci-dessous utilise `sorry` ou un axiome personnalisé |

| Théorème | Signification |
| --- | --- |
| `post_claim_does_not_follow` | « Dans 180 jours, les fournisseurs devront commencer à stocker » ne découle pas du projet de loi. |
| `retention_by_day_180_is_possible` | Cela pourrait quand même arriver d’ici là, si le Cabinet agit à temps. |
| `expired_order_requires_nothing` | Après son dernier jour, un arrêté n’exige plus de stockage. Son secret peut continuer. |
| `government_must_justify_iff` | Quatre des sept mesures modélisées n’ont pas de juge au préalable. Si un tribunal conclut que l’une d’elles est une fouille, le gouvernement doit démontrer qu’elle est raisonnable. |
| `retention_turns_on_section_eight` | Si la conservation relève de la compétence fédérale et ne limite pas l’expression, le résultat dépend exactement des articles 8 et 1. |
| `secrecy_turns_on_section_one` | Selon les prémisses du modèle, si le secret relève de la compétence fédérale, le résultat dépend exactement de l’article 1. |
| `premises_do_not_decide` | Les prémisses du modèle sont compatibles avec les deux issues : toutes les mesures survivent, ou seule la conservation tombe. C’est un fait sur le modèle, et non la preuve que la loi est peu claire. |
| `no_declaration_before_assent` | Aucune demande d’invalidation du projet de loi avant la sanction royale. |
| `part_one_not_in_federal_court_review` | Le contrôle judiciaire de la Cour fédérale prévu par la partie 2 ne vise pas les pouvoirs de la police et du SCRS de la partie 1. |
| `one_path_to_win` | Un ensemble de constatations suffisant pour faire échouer la conservation. Il y en a d’autres. |

Pour le vérifier, installez [elan](https://github.com/leanprover/elan) et exécutez `lake build`.

Le modèle porte sur la contestation de la loi elle-même, et non d’une fouille, d’un règlement ou d’un arrêté en particulier. Il laisse de côté les articles 7 et 11 de la *Charte*, les demandes étrangères, les inspections, la divulgation volontaire et le choix de la réparation. Deux réviseurs d’IA (GPT et Gemini) ont mis à l’épreuve la première version avec des contre-exemples Lean, et le modèle a été réécrit pour corriger ce qu’ils ont trouvé. Aucun avocat ne l’a révisé.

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
