<?php
    define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Cliente.php';
require_once BASE . '/Database/DAOCliente.php';
require_once BASE . '/Database/Conexao.php';

$nome = $_POST['nome'];
$telefone = $_POST['telefone'];
$mensalidade = $_POST['mensalidade'];
$id = $_POST['id'];


$cliente = new Cliente($nome, $telefone, $mensalidade, $id);
$daoCliente = new DAOCliente();

if ($daoCliente->altera($cliente)) {
    
} else {
    
}
?>