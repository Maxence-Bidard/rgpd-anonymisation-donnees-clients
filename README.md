# RGPD : extraction et anonymisation de données clients

Remettre en conformité RGPD les données du CRM d'un assureur auto sanctionné par la CNIL, et fournir à l'équipe commerciale un jeu de données **anonymisé** qu'elle peut exploiter sans risque.

**Outils :** SQL · SQLite · Power Query · RGPD
**Contexte :** projet du parcours Data Analyst d'OpenClassrooms (juillet 2026). L'entreprise et ses clients sont fictifs.

---

## Le problème

Après la plainte d'un client, la CNIL a limité pendant 6 mois les traitements de données de l'entreprise : données trop anciennes conservées, aucune procédure pour répondre aux demandes des clients. L'équipe commerciale ne pouvait plus piloter son activité.

## 1. Les recommandations RGPD

5 règles de gestion pour la direction (`livrables/recommandations-rgpd.pdf`) :

1. Limiter la durée de conservation et purger automatiquement les données obsolètes
2. Organiser la réponse aux demandes des clients (accès, rectification, effacement), en un mois maximum
3. Ne collecter que le nécessaire : le n° de sécurité sociale et le groupe sanguin n'ont rien à faire dans un devis auto
4. Restreindre l'accès aux données personnelles et analyser sur des données anonymisées
5. Tenir un registre des traitements et désigner un DPO

## 2. L'extraction en SQL

La table `base_client` du CRM a 28 colonnes. La requête (`requete_extraction.sql`) n'en garde que **16**, les dossiers complets de 2022, soit **1 158 clients**.

Colonnes écartées, en application du principe de minimisation :
- **données sensibles** (article 9 du RGPD) : n° de sécurité sociale, groupe sanguin ;
- **identifiants directs** : nom, email, identifiant web, adresse, latitude, longitude ;
- **quasi-identifiants** (risque de recoupement) : employeur, métier ;
- **donnée confidentielle** : tarif du devis.

## 3. L'anonymisation avec Power Query

L'objectif est de rendre toute ré-identification **impossible et irréversible**. C'est ce qui distingue l'anonymisation de la pseudonymisation, qui reste soumise au RGPD.

| Donnée | Transformation |
|---|---|
| Identifiant client | Remplacé par un index neutre |
| Date de naissance | Tranche d'âge (18-25, 26-35…) |
| Revenus, valeur de la résidence | Intervalles |
| Nombre d'enfants | Oui / Non |
| Date de la demande | Année et mois seulement |
| Valeurs manquantes | « Non renseigné » |
| Âges de véhicule négatifs | Corrigés (mis à vide) |
| Préfixes parasites « z_ » | Nettoyés |

![Étapes Power Query](captures/etape-anonymisation.png)

Le résultat suit les 3 critères de la CNIL : on ne peut plus **individualiser** une personne, la **corréler** à une autre source, ni **inférer** une information certaine sur elle.

![Jeu de données anonymisé](captures/tableau-anonymise.png)

## Contenu du dépôt

| Fichier | Description |
|---|---|
| `requete_extraction.sql` | La requête d'extraction |
| `donnees_anonymisees.csv` | Le jeu de données final, anonymisé (1 158 lignes) |
| `livrables/recommandations-rgpd.pdf` | La note de recommandations pour la direction |
| `livrables/rapport-de-traitement.pdf` | Le rapport complet de la démarche |
| `captures/` | Les étapes en images |

Les données brutes du CRM ne sont volontairement **pas** publiées ici.
