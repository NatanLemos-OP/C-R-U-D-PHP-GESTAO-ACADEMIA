<?php
define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Funcionario.php';
require_once BASE . '/Database/DAOFuncionario.php';
require_once BASE . '/Database/Conexao.php';

$nome = $_POST['nome'];
$salario = $_POST['salario'];
$horasSemanais = $_POST['horasSemanais'];
$numAlunos = $_POST['numAlunos'];

$funcionario = new Funcionario($nome, $salario, $horasSemanais, $numAlunos);
$daoFuncionario = new DAOFuncionario();

if ($daoFuncionario->inclui($funcionario)) {
   
} else {
    
}
?>