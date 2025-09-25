function enviaDadosParaInclusao(event) {
    const dadosEquipamento = new FormData(document.querySelector('form'));
    const opcoes = {
        method: 'post',
        body: dadosEquipamento
    };
    fetch('http://localhost/academia10/academia10-Back/API/Equipamento/Novo.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            document.querySelector('form').reset();
        });

}

document.querySelector('#btn-cadastrar-equipamento').addEventListener('click', enviaDadosParaInclusao);
