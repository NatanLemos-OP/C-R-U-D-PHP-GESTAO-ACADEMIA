let dados = [];

function carregaDados() {
    fetch('http://localhost/academia10/academia10-Back/API/Produto/Lista.php')
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            dados = json;
            gerarLinhasNaTabela();
        })
}

function gerarLinhasNaTabela() {
    let tbody = document.querySelector('#tabelaProdutos tbody');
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
        btEd.setAttribute('data-indice-produto', i);
        btEd.addEventListener('click', preencheFormParaEdicao);

        btEx.innerText = 'Excluir';
        btEx.setAttribute('data-id-produto', dados[i].idproduto);
        btEx.addEventListener('click', enviaDadosParaExclusao);

        td1.innerText = dados[i].idproduto;
        td2.innerText = dados[i].nome;
        td3.innerText = dados[i].descricao;
        td4.innerText = dados[i].preco;
        td5.innerText = dados[i].quantidade;

        td6.append(btEd);
        td7.append(btEx);

        tr.append(td1, td2, td3, td4, td5, td6, td7);
        tbody.append(tr);
    }
}

function preencheFormParaEdicao(event) {
    const indice = event.target.getAttribute('data-indice-produto');
    document.querySelector('#id').value = dados[indice].idproduto;
    document.querySelector('#nome').value = dados[indice].nome;
    document.querySelector('#descricao').value = dados[indice].descricao;
    document.querySelector('#preco').value = dados[indice].preco;
    document.querySelector('#quantidade').value = dados[indice].quantidade;
}

function enviaDadosParaExclusao(event) {
    const id = event.target.getAttribute('data-id-produto');
    const dadosProduto = new FormData();
    dadosProduto.append('id', id);

    const opcoes = {
        method: 'post',
        body: dadosProduto
    };

    fetch('http://localhost/academia10/academia10-Back/API/Produto/Delete.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaDados();
        });
    window.location.reload(true);
}

function enviaDadosParaEdicao(event) {
    const dadosProduto = new FormData(document.querySelector('#formEditarProduto'));
    const opcoes = {
        method: 'post',
        body: dadosProduto
    };

    fetch('http://localhost/academia10/academia10-Back/API/Produto/Update.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaDados();
            document.querySelector('#formEditarProduto').reset();
        });
    window.location.reload(true);
}

document.querySelector('#formEditarProduto').addEventListener('submit', function (event) {
    event.preventDefault(); // Evita o comportamento padrão do formulário
    enviaDadosParaEdicao(event);
});

window.addEventListener('load', () => {
    carregaDados();
});
