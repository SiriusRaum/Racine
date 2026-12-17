<?php
session_start();

require_once __DIR__ . '/../app/Controllers/AuthController.php';

$controller = new AuthController();
$page = $_GET['page'] ?? 'home';

switch ($page) {
    case 'login':
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $controller->login();
        } else {
            $controller->showLoginForm();
        }
        break;

    case 'logout':
        $controller->logout();
        break;

    default:
        // Page d'accueil temporaire
        if (isset($_SESSION['user'])) {
            echo 'Bienvenue ' . htmlspecialchars($_SESSION['user']['prenom']) . ' !';
            echo ' | <a href="index.php?page=logout">Déconnexion</a>';
        } else {
            echo '<a href="index.php?page=login">Se connecter</a>';
        }
        break;
}