<?php
    define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

require_once BASE . '/Model/Produto.php';
require_once BASE . '/Database/DAOProduto.php';
require_once BASE . '/Database/Conexao.php';

$idproduto = $_POST['id'];
$nome = $_POST['nome'];
$descricao = $_POST['descricao'];
$preco = $_POST['preco'];
$quantidade = $_POST['quantidade'];


$produto = new Produto(
    $nome,
    $descricao,
    $preco,
    $quantidade,
    $idproduto
);

$daoProduto = new DAOProduto();

if ($daoProduto->altera($produto)) {
   
} else {
   
}
?>