let equipamentoDados = [];

function carregaEquipamentoDados() {
    fetch('http://localhost/academia10/academia10-Back/API/Equipamento/Lista.php')
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            equipamentoDados = json;
            gerarLinhasNaTabela();
        })
}

function gerarLinhasNaTabela() {
    let tbody = document.querySelector('#equipamentoTable tbody');
    tbody.innerHTML = '';

    for (let i = 0; i < equipamentoDados.length; i++) {
        let tr = document.createElement('tr');

        let td1 = document.createElement('td');
        let td2 = document.createElement('td');
        let td3 = document.createElement('td');
        let td4 = document.createElement('td');
        let td5 = document.createElement('td');
        let td6 = document.createElement('td');
        let td7 = document.createElement('td');

        let btEd = document.createElement('button');
        let btEx = document.createElement('button');

        btEd.innerText = 'Editar';
        btEd.setAttribute('data-indice-equipamento', i);
        btEd.addEventListener('click', preencheFormParaEdicao);

        btEx.innerText = 'Excluir';
        btEx.setAttribute('data-id-equipamento', equipamentoDados[i].IdEquipamento);
        btEx.addEventListener('click', enviaDadosParaExclusao);

        td1.innerText = equipamentoDados[i].IdEquipamento;
        td2.innerText = equipamentoDados[i].Quantidade;
        td3.innerText = equipamentoDados[i].Nome;
        td4.innerText = equipamentoDados[i].Peso;

        td6.append(btEd);
        td7.append(btEx);

        tr.append(td1, td2, td3, td4, td6, td7);
        tbody.append(tr);
    }
}

function preencheFormParaEdicao(event) {
    const indice = event.target.getAttribute('data-indice-equipamento');
    document.querySelector('#id').value = equipamentoDados[indice].IdEquipamento;
    document.querySelector('#quantidade').value = equipamentoDados[indice].Quantidade;
    document.querySelector('#nome').value = equipamentoDados[indice].Nome;
    document.querySelector('#peso').value = equipamentoDados[indice].Peso;
}

function enviaDadosParaExclusao(event) {
    const id = event.target.getAttribute('data-id-equipamento');
    const dadosEquipamento = new FormData();
    dadosEquipamento.append('id', id);

    const opcoes = {
        method: 'post',
        body: dadosEquipamento
    };

    fetch('http://localhost/academia10/academia10-Back/API/Equipamento/Delete.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaEquipamentoDados();
        })
    window.location.reload(true);
}

function enviaDadosParaEdicao(event) {
    const dadosEquipamento = new FormData(document.querySelector('#equipamentoForm'));
    const opcoes = {
        method: 'post',
        body: dadosEquipamento
    };

    fetch('http://localhost/academia10/academia10-Back/API/Equipamento/Update.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaEquipamentoDados();
            document.querySelector('#equipamentoForm').reset();
        });
    window.location.reload(true);
}

document.querySelector('#equipamentoForm').addEventListener('submit', enviaDadosParaEdicao);

window.addEventListener('load', () => {
    carregaEquipamentoDados();
});
