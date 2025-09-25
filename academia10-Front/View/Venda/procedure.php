<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="shortcut icon" href="../../img/academia.png" type="image/x-icon">
    <link rel="stylesheet" href="../../Style/geralTabela1.css">
    <title>Lista Clientes</title>
</head>

<body>
    
    <table border="1">
        <tr>
            <th>Anos</th>
            <th>Mês</th>
            <th>Lucro Mensal</th>
        </tr>

    
    
        <?php

        define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10');

        require_once BASE . '/Model/Cliente.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOFichadeTreino.php';
        require_once BASE . '/Database/DAOconjunto_equipamento.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOProduto.php';
        require_once BASE . '/Database/DAOVenda.php';
        require_once BASE . '/Database/Conexao.php';


        $daoConexao = new DAOvENDA();
        $lista = $daoConexao->listap2();

        foreach ($lista as $registro) {
            echo '<tr>';
            echo '<td>' . $registro['ano'] . '</td>';
            echo '<td>' . $registro['mes'] . '</td>';
            echo '<td>' . $registro['lucro_mensal'] . '</td>';
            ?>
            <?php
            echo '</tr>';
        }
        ?>
    </table>

    <table border="1">
        <tr>
            <th>Anos</th>
            <th>Mês</th>
            <th>Lucro Mensal</th>
        </tr>

    
    
        <?php

        require_once BASE . '/Model/Cliente.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOFichadeTreino.php';
        require_once BASE . '/Database/DAOconjunto_equipamento.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOProduto.php';
        require_once BASE . '/Database/DAOVenda.php';
        require_once BASE . '/Database/Conexao.php';


        $daoConexao = new DAOvENDA();
        $lista = $daoConexao->listap3();

        foreach ($lista as $registro) {
            echo '<tr>';
            echo '<td>' . $registro['ano'] . '</td>';
            echo '<td>' . $registro['mes'] . '</td>';
            echo '<td>' . $registro['lucro_mensal'] . '</td>';
            ?>
            <?php
            echo '</tr>';
        }
        ?>
    </table>

    <table border="1">
        <tr>
            <th>Anos</th>
            <th>Mês</th>
            <th>Lucro Mensal</th>
        </tr>

    
    
        <?php

        require_once BASE . '/Model/Cliente.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOFichadeTreino.php';
        require_once BASE . '/Database/DAOconjunto_equipamento.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOProduto.php';
        require_once BASE . '/Database/DAOVenda.php';
        require_once BASE . '/Database/Conexao.php';


        $daoConexao = new DAOvENDA();
        $lista = $daoConexao->listap4();

        foreach ($lista as $registro) {
            echo '<tr>';
            echo '<td>' . $registro['ano'] . '</td>';
            echo '<td>' . $registro['mes'] . '</td>';
            echo '<td>' . $registro['lucro_mensal'] . '</td>';
            ?>
            <?php
            echo '</tr>';
        }
        ?>
    </table>

    <table border="1">
        <tr>
            <th>Anos</th>
            <th>Mês</th>
            <th>Lucro Mensal</th>
        </tr>

    
    
        <?php

        require_once BASE . '/Model/Cliente.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOFichadeTreino.php';
        require_once BASE . '/Database/DAOconjunto_equipamento.php';
        require_once BASE . '/Database/DAOCliente.php';
        require_once BASE . '/Database/DAOProduto.php';
        require_once BASE . '/Database/DAOVenda.php';
        require_once BASE . '/Database/Conexao.php';


        $daoConexao = new DAOvENDA();
        $lista = $daoConexao->listap5();

        foreach ($lista as $registro) {
            echo '<tr>';
            echo '<td>' . $registro['ano'] . '</td>';
            echo '<td>' . $registro['mes'] . '</td>';
            echo '<td>' . $registro['lucro_mensal'] . '</td>';
            ?>
            <?php
            echo '</tr>';
        }
        ?>
    </table>
    </div>
    <style>
    .return-button {
        position: fixed;
        bottom: 20px;
        left: 20px;
        background-color: #007bff;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }
    </style>

<button class="return-button" onclick="window.history.back()">Voltar</button>

</body>

</html>