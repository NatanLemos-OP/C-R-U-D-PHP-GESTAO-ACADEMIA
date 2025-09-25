function enviaDadosParaInclusao(event) {
    event.preventDefault();

    const dados = new FormData(document.querySelector('form'));
    const opcoes = {
        method: 'post',
        body: dados
    };

    fetch('http://localhost/academia10/academia10-Back/API/Produto/Novo.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            console.log(json); // Adicione esta linha para verificar a resposta no console
            alert(json.mensagem);
            document.querySelector('form').reset();
        })
        .catch(function (error) {
            console.error('Erro na requisição:', error);
        });

}

document.querySelector('#btn-cadastrar').addEventListener('click', enviaDadosParaInclusao);
