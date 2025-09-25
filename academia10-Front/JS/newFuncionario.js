function enviaDadosParaInclusao(event) {
    const dados = new FormData(document.querySelector('#newFuncionarioForm'));
    const opcoes = {
        method: 'post',
        body: dados
    };

    fetch('http://localhost/academia10/academia10-Back/API/Funcionario/Novo.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            document.querySelector('#newFuncionarioForm').reset();
        });
    window.location.href = '../View/Funcionario/listaFuncionario.html';
}

document.querySelector('#btn-cadastrar').addEventListener('click', enviaDadosParaInclusao);
