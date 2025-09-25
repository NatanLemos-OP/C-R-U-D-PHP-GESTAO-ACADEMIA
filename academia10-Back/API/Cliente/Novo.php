<?php

define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Cliente.php';
require_once BASE . '/Database/DAOCliente.php';
require_once BASE . '/Database/Conexao.php';

$nome = $_POST['nome'];
$telefone = $_POST['telefone'];
$mensalidade = $_POST['mensalidade'];

$Cliente = new Cliente( $nome, $telefone, $mensalidade);
$daoCliente = new DAOCliente();

if ($daoCliente->inclui($Cliente)) {
    echo '{"mensagem": "Foi."}';
} else {
    echo '{"mensagem": "N Foi."}';
}
