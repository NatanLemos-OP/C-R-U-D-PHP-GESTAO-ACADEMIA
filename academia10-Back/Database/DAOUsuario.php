<?php

class DAOUsuario
{
    // Adicione o método autenticarUsuario ao seu DAOUsuario.php
    public function autenticarUsuario(Usuario $usuario)
    {

        $sql = 'SELECT id FROM usuario WHERE nome = ? AND senha = ?';
        $pst = conexao::getPreparedStatement($sql);
        $pst->bindValue(1, $usuario->getNome());
        $pst->bindValue(2, $usuario->getSenha());
        $pst->execute();

        // Verifica se encontrou um usuário correspondente
        return $pst->rowCount() > 0;

    }
    public function listaTodos()
    {
        $lista = [];
        $pst = conexao::getPreparedStatement('SELECT * FROM usuario;');
        $pst->execute();
        $lista = $pst->fetchAll(PDO::FETCH_ASSOC);
        return $lista;
    }

    public function inclui(Usuario $usuario)
    {
        $sql = 'INSERT INTO usuario (nome, senha) VALUES (?, ?);';
        $pst = conexao::getPreparedStatement($sql);

        $pst->bindValue(1, $usuario->getNome());
        $pst->bindValue(2, $usuario->getSenha());

        if ($pst->execute()) {
            return true;
        } else {
            return false;
        }
    }

    public function exclui($id)
    {
        $sql = 'DELETE FROM usuario WHERE id = ?;';

        $pst = conexao::getPreparedStatement($sql);
        $pst->bindValue(1, $id);
        if ($pst->execute()) {
            return true;
        } else {
            return false;
        }
    }


    public function altera(Usuario $usuario)
    {
        $sql = 'UPDATE usuario SET nome = ?, senha = ? WHERE id = ?;';
        $pst = conexao::getPreparedStatement($sql);

        $pst->bindValue(1, $usuario->getNome());
        $pst->bindValue(2, $usuario->getSenha());
        $pst->bindValue(3, $usuario->getId());

        if ($pst->execute()) {
            return true;
        } else {
            return false;
        }
    }

    public function procuraUm($id)
    {
        $lista = [];
        $pst = conexao::getPreparedStatement('SELECT * FROM usuario WHERE id = ?;');
        $pst->bindValue(1, $id);
        $pst->execute();
        $lista = $pst->fetchAll(PDO::FETCH_ASSOC);
        return $lista;
    }
}
?>