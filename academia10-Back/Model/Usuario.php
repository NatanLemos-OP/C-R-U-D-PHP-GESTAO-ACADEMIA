<?php

class Usuario
{
    private $id;

    private $nome;

    private $senha;

    public function __construct($nome, $senha, $id = null)
    {
        $this->nome = $nome;
        $this->senha = $senha;
        $this->id = $id;
    }

    /**
     * @return mixed
     */
    public function getId()
    {
        return $this->id;
    }

    /**
     * @param mixed $id
     * @return self
     */
    public function setId($id): self
    {
        $this->id = $id;
        return $this;
    }

    /**
     * @return mixed
     */
    public function getNome()
    {
        return $this->nome;
    }

    /**
     * @param mixed $nome
     * @return self
     */
    public function setNome($nome): self
    {
        $this->nome = $nome;
        return $this;
    }

    /**
     * @return mixed
     */
    public function getSenha()
    {
        return $this->senha;
    }

    /**
     * @param mixed $senha
     * @return self
     */
    public function setSenha($senha): self
    {
        $this->senha = $senha;
        return $this;
    }
}

?>
