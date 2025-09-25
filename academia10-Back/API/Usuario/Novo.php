<?php
define('BASE', $_SERVER['DOCUMENT_ROOT'] . '/caminho/do/seu/projeto/');

require_once BASE . '/Model/Usuario.php';
require_once BASE . '/Database/DAOUsuario.php';
require_once BASE . '/Database/Conexao.php';

// Obtém os dados do formulário de registro
$nomeUsuario = $_POST['username'];
$senha = $_POST['password'];

// Cria uma instância do objeto Usuario
$novoUsuario = new Usuario($nomeUsuario, $senha);

// Cria uma instância do DAOUsuario
$daoUsuario = new DAOUsuario();

// Tenta incluir o novo usuário
if ($daoUsuario->inclui($novoUsuario)) {
     echo json_encode(['mensagem' => 'Usuário cadastrado com sucesso']);
} else {
    echo json_encode(['mensagem' => 'Falha ao cadastrar usuário']);
}

