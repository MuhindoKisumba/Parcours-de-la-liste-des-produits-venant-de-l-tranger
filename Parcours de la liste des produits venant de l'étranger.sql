/***************************************************************************************************
* CURSEUR POSTGRESQL
* Parcours de la liste des produits venant de l'étranger
***************************************************************************************************/

DO
$$
DECLARE
    -- Variables de récupération
    v_id           INTEGER;
    v_nom          VARCHAR(200);
    v_categorie    VARCHAR(100);
    v_prix         NUMERIC(12,2);
    v_stock        INTEGER;
    v_pays         VARCHAR(100);

    -- Déclaration du curseur
    cur_produits CURSOR FOR
        SELECT
            id_produit,
            nom_produit,
            categorie,
            prix,
            stock,
            pays_origine
        FROM produits
        WHERE origine = 'Étranger'
        ORDER BY nom_produit;

BEGIN

    -- Ouverture du curseur
    OPEN cur_produits;

    LOOP

        -- Lecture d'une ligne
        FETCH cur_produits
        INTO
            v_id,
            v_nom,
            v_categorie,
            v_prix,
            v_stock,
            v_pays;

        -- Sortir lorsqu'il n'y a plus de données
        EXIT WHEN NOT FOUND;

        -- Traitement
        RAISE NOTICE
        'ID : %, Produit : %, Catégorie : %, Prix : %, Stock : %, Pays : %',
        v_id,
        v_nom,
        v_categorie,
        v_prix,
        v_stock,
        v_pays;

    END LOOP;

    -- Fermeture du curseur
    CLOSE cur_produits;

END;
$$;