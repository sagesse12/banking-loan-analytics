/*Calcule des indicateur du portefeuille */
SELECT
    COUNT(*)                          AS nb_prets,
    SUM(funded_amnt)                  AS montant_accorde,
    SUM(total_rec_prncp)              AS capital_rembourse,
    SUM(out_prncp)                    AS encours,
    ROUND(100.0 * SUM(total_rec_prncp) / SUM(funded_amnt), 1)
        AS taux_remboursement_capital,
    ROUND(100.0 * COUNT(*) FILTER (WHERE statut = 'Défaut')
        / NULLIF(COUNT(*) FILTER (WHERE statut IN ('Remboursé','Défaut')), 0), 1)
        AS taux_defaut,
    ROUND(100.0 * COUNT(*) FILTER (WHERE statut = 'En retard')
        / NULLIF(COUNT(*) FILTER (WHERE statut IN
          ('En cours','En retard','Délai de grâce')), 0), 1)
        AS taux_retard
FROM prets;

/*Risque par annee et duree*/
SELECT
    EXTRACT(YEAR FROM issue_d) AS annee,
    duree_mois,
    COUNT(*) AS nb_prets,
    ROUND(100.0 * COUNT(*) FILTER (WHERE statut IN ('Remboursé','Défaut'))
        / COUNT(*), 1) AS pct_termines,
    ROUND(100.0 * COUNT(*) FILTER (WHERE statut = 'Défaut')
        / NULLIF(COUNT(*) FILTER (WHERE statut IN ('Remboursé','Défaut')), 0), 1)
        AS taux_defaut
FROM prets
GROUP BY annee, duree_mois
ORDER BY annee, duree_mois;