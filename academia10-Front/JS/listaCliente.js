let dados = [];

function carregaDados() {
    fetch('http://localhost/academia10/academia10-Back/API/Cliente/Lista.php')
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            dados = json;
            gerarLinhasNaTabela();
        })
}

function gerarLinhasNaTabela() {
    let tbody = document.querySelector('table tbody');
    tbody.innerHTML = '';

    for (let i = 0; i < dados.length; i++) {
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
        btEd.setAttribute('data-indice-cliente', i);
        btEd.addEventListener('click', preencheFormParaEdicao);

        btEx.innerText = 'Excluir';
        btEx.setAttribute('data-id-cliente', dados[i].IdCliente);
        btEx.addEventListener('click', enviaDadosParaExclusao);

        td1.innerText = dados[i].IdCliente;
        td2.innerText = dados[i].Nome;
        td3.innerText = dados[i].Telefone;
        td4.innerText = dados[i].Mensalidade;

        td6.append(btEd);
        td7.append(btEx);

        tr.append(td1, td2, td3, td4, td6, td7);
        tbody.append(tr);
    }
}
function preencheFormParaEdicao(event) {
    const indice = event.target.getAttribute('data-indice-cliente');
    document.querySelector('#id').value = dados[indice].IdCliente;
    document.querySelector('#nome').value = dados[indice].Nome;
    document.querySelector('#telefone').value = dados[indice].Telefone;
    document.querySelector('#mensalidade').value = dados[indice].Mensalidade;
}

function enviaDadosParaExclusao(event) {
    const id = event.target.getAttribute('data-id-cliente');
    const dadosCliente = new FormData();
    dadosCliente.append('id', id);

    const opcoes = {
        method: 'post',
        body: dadosCliente
    };

    fetch('http://localhost/academia10/academia10-Back/API/Cliente/Delete.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaDados();

        })
    window.location.reload(true);
}


function enviaDadosParaEdicao(event) {
   
    const dadosCliente = new FormData(document.querySelector('form'));
    const opcoes = {
        method: 'post',
        body: dadosCliente
    };

    fetch('http://localhost/academia10/academia10-Back/API/Cliente/Update.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaDadosClientes();
            document.querySelector('form').reset();
        });
    window.location.reload(true);
}

document.querySelector('form').addEventListener('submit', enviaDadosParaEdicao);



window.addEventListener('load', () => {
    carregaDados();
});
