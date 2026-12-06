CREATE TABLE IF NOT EXISTS signalements (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    reference TEXT NOT NULL UNIQUE,
    idDemande TEXT NOT NULL UNIQUE,
    categorie TEXT NOT NULL CHECK (
        categorie IN ('voirie', 'eclairage', 'dechets', 'autre')
    ),
    description TEXT CHECK (length(description) <= 1000),
    adresse TEXT,
    latitude REAL CHECK (latitude BETWEEN -90 AND 90),
    longitude REAL CHECK (longitude BETWEEN -180 AND 180),
    statut TEXT NOT NULL DEFAULT 'DECLARE' CHECK (
        statut IN ('DECLARE', 'VALIDE', 'REJETE')
    ),
    quartierId TEXT,
    motifRejet TEXT,
    dateCreation TEXT NOT NULL DEFAULT (
        strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
    ),
    CHECK (
        (adresse IS NOT NULL AND length(trim(adresse)) > 0)
        OR (latitude IS NOT NULL AND longitude IS NOT NULL)
    ),
    CHECK (
        statut != 'REJETE'
        OR (motifRejet IS NOT NULL AND length(trim(motifRejet)) > 0)
    )
);
