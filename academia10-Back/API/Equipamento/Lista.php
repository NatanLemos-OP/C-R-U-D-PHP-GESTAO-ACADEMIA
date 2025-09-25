<?php

define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Equipamento.php';
require_once BASE . '/Database/DAOEquipamento.php';
require_once BASE . '/Database/Conexao.php';


$daoConexao = new DAOEquipamento();
$lista = $daoConexao->listaTodos();

echo json_encode($lista);