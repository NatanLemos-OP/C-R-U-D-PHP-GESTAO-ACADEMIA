<?php
define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');
require_once BASE . '/Model/Produto.php';
require_once BASE . '/Database/DAOProduto.php';
require_once BASE . '/Database/Conexao.php';

$daoConexao = new DAOProduto();
$lista = $daoConexao->listaTodos();


echo json_encode($lista);