<?php

define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Funcionario.php';
require_once BASE . '/Database/DAOFuncionario.php';
require_once BASE . '/Database/Conexao.php';


$daoConexao = new DAOFuncionario();
$lista = $daoConexao->listaTodos();
echo json_encode($lista);