<?php
// Configuration de la base de données.
// Les valeurs viennent des variables d'environnement (fichier .env chargé par Docker),
// donc aucun mot de passe n'est écrit dans le code.
return [
    'host'     => getenv('DB_HOST') ?: 'db', // 'db' = nom du service MySQL dans docker-compose.yml
    'name'     => getenv('DB_NAME') ?: '',
    'user'     => getenv('DB_USER') ?: '',
    'password' => getenv('DB_PASSWORD') ?: '',
    'charset'  => 'utf8mb4',
];
