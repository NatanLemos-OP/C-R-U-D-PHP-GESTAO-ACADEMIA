<?php
    define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');
define('HOST', $_SERVER['HTTP_HOST']);
define('FOLDER', 'academia10');

require_once BASE . '/Model/Produto.php';
require_once BASE . '/Database/DAOProduto.php';
require_once BASE . '/Database/Conexao.php';

$daoProduto = new DAOProduto();
$id = $_POST['id'];

if ($daoProduto->exclui($id)) {
   
} else {
    
}
?>

?>