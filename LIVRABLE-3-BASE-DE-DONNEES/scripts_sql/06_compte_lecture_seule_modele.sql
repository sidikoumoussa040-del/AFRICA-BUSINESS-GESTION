-- AFRICA BUSINESS SARL
-- 06 - Modèle de création d'un compte collaborateur en lecture seule
-- À exécuter par l'administrateur sur le serveur MySQL cloud.
-- IMPORTANT : remplacer les valeurs entre chevrons avant exécution.
-- Ne jamais committer ce fichier avec un vrai mot de passe ou une IP sensible.

CREATE USER 'collaborateur_lecture'@'<HOTE_AUTORISE>'
IDENTIFIED BY '<MOT_DE_PASSE_LONG_ET_UNIQUE>';

GRANT SELECT ON AFRICA_BUSINESS.* 
TO 'collaborateur_lecture'@'<HOTE_AUTORISE>';

-- Vérifier les droits accordés :
SHOW GRANTS FOR 'collaborateur_lecture'@'<HOTE_AUTORISE>';

-- Pour révoquer l'accès :
-- REVOKE SELECT ON AFRICA_BUSINESS.* FROM 'collaborateur_lecture'@'<HOTE_AUTORISE>';
-- DROP USER 'collaborateur_lecture'@'<HOTE_AUTORISE>';

-- Le compte n'a volontairement aucun droit INSERT, UPDATE, DELETE,
-- CREATE, ALTER, DROP ou GRANT.
