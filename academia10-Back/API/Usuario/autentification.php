<?php
define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');
require_once BASE . '/Model/Usuario.php';
require_once BASE . '/Database/DAOUsuario.php';
require_once BASE . '/Database/Conexao.php';


$nomeUsuario = $_POST['username'];
$senha = $_POST['password'];


$usuario = new Usuario($nomeUsuario, $senha);


$daoUsuario = new DAOUsuario();


$autenticado = $daoUsuario->autenticarUsuario($usuario);


if ($autenticado) {
    echo json_encode(['autenticado' => true]);
} else {
    echo json_encode(['autenticado' => false]);
}

?>