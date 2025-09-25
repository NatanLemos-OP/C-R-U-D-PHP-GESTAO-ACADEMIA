<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="../../Style/GeralForm.css">
    <link rel="shortcut icon" href="../../img/academia.png" type="image/x-icon">
    <title>Nova Modalidade</title>
    <style>
        
    </style>
</head>
<body>
    <br>
<div class="container">
<?php
    if(isset($_GET['status'])){
        echo '<script>alert("Salvo com sucesso")</script>';
    }
    ?>
    <h1>Modalidade</h1>
    <form action="novo.php" method="post">
        <label for="nomeDaModalidade">Nome da Modalidade:</label>
        <input type="text" name="nomeDaModalidade" id="nomeDaModalidade" required>

        <label for="tipo">Tipo:</label>
        <input type="text" name="tipo" id="tipo">

        <label for="qtdDias">Quantidade de Dias:</label>
        <input type="text" name="qtdDias" id="qtdDias">

        <label for="nmrAlunos">Número de Alunos:</label>
        <input type="text" name="nmrAlunos" id="nmrAlunos">

        <button type="submit">Cadastrar</button>
        <br>
        <button type="reset">Limpar</button>
    </form>
</div>
</body>

</html>
