<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="../../Style/geralTabela.css">
    <link rel="shortcut icon" href="../../img/academia.png" type="image/x-icon">
    <title>Lista Modalidades</title>
</head>
<body>

    <table border="1">
        <tr>
            <th>IdModalidade</th>
            <th>NomeDaModalidade</th>
            <th>Tipo</th>
            <th>QTDdias</th>
            <th>NmrAlunos</th>
            <th colspan="2">Ação</th>
        </tr>

        <?php

        define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/academia10/academia10-Back/');

        require_once BASE . '/Model/Modalidade.php';
        require_once BASE . '/Database/DAOModalidade.php';
        require_once BASE . '/Database/Conexao.php';


        $daoConexao = new DAOModalidade();
        $lista = $daoConexao->listaTodos();

        foreach ($lista as $registro) {
            echo '<tr>';
            echo '<td>' . $registro['IdModalidade'] . '</td>';
            echo '<td>' . $registro['NomeDaModalidade'] . '</td>';
            echo '<td>' . $registro['Tipo'] . '</td>';
            echo '<td>' . $registro['QTDdias'] . '</td>';
            echo '<td>' . $registro['NmrAlunos'] . '</td>';
            ?>
            <td>
                <form action="Delete.php" method="post">
                    <input type="hidden" name="IdModalidade" id="IdModalidade" value="<?= $registro['IdModalidade'] ?>">
                    <button>Excluir</button>
                </form>
            </td>

            <td>
                <form action="FormAltera.php" method="post">
                    <input type="hidden" name="IdModalidade" id="IdModalidade" value="<?= $registro['IdModalidade'] ?>">
                    <input type="hidden" name="NomeDaModalidade" id="NomeDaModalidade"
                        value="<?= $registro['NomeDaModalidade'] ?>">
                    <input type="hidden" name="Tipo" id="Tipo" value="<?= $registro['Tipo'] ?>">
                    <input type="hidden" name="QTDdias" id="QTDdias" value="<?= $registro['QTDdias'] ?>">
                    <input type="hidden" name="NmrAlunos" id="NmrAlunos" value="<?= $registro['NmrAlunos'] ?>">

                    <button>Editar</button>
                </form>
            </td>
            <?php
            echo '</tr>';
        }
        ?>
    </table>
</body>

</html>