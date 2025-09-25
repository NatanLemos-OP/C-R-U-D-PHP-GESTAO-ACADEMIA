
    <?php
        define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

    require_once BASE . '/Model/Equipamento.php';
    require_once BASE . '/Database/DAOEquipamento.php';
    require_once BASE . '/Database/Conexao.php';

    $quantidade = $_POST['quantidade'];
    $nome = $_POST['nome'];
    $peso = $_POST['peso'];

    $equipamento = new Equipamento($quantidade, $nome, $peso);
    $daoEquipamento = new DAOEquipamento();

    if ($daoEquipamento->inclui($equipamento)) {
       
    } else {
       
    }
 
