<?php
    define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Funcionario.php';
require_once BASE . '/Database/DAOFuncionario.php';
require_once BASE . '/Database/Conexao.php';

$id = $_POST['id'];
$nome = $_POST['nome'];
$salario = $_POST['salario'];
$horasSemanais = $_POST['horasSemanais'];
$numAlunos = $_POST['numAlunos'];

$funcionario = new Funcionario($nome, $salario, $horasSemanais, $numAlunos, $id);
$daoFuncionario = new DAOFuncionario();

if ($daoFuncionario->altera($funcionario)) {
    
} else {
   
}
?>