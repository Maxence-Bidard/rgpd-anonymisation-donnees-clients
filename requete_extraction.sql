SELECT
    id_client,
    sexe,
    date_naissance,
    revenus,
    valeur_residence_prin,
    nombre_enfants,
    enfant_conduite_accompagne,
    formation,
    usage_vehicule,
    type_vehicule,
    est_rouge,
    age_vehicule,
    type_conduite,
    points_perdus,
    formule,
    date_demande
FROM base_client
WHERE etat_dossier = 'complet'
  AND strftime('%Y', date_demande) = '2022';
