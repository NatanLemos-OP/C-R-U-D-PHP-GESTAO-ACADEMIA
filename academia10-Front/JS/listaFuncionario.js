let funcionariosDados = [];

function carregaFuncionarios() {
    fetch('http://localhost/academia10/academia10-Back/API/Funcionario/Lista.php')
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            funcionariosDados = json;
            gerarLinhasNaTabela();
        })
}

function gerarLinhasNaTabela() {
    let tbody = document.querySelector('#funcionariosTable tbody');
    tbody.innerHTML = '';

    for (let i = 0; i < funcionariosDados.length; i++) {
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
        btEd.setAttribute('data-indice-funcionario', i);
        btEd.addEventListener('click', preencheFormParaEdicao);

        btEx.innerText = 'Excluir';
        btEx.setAttribute('data-id-funcionario', funcionariosDados[i].IdFuncionario);
        btEx.addEventListener('click', enviaDadosParaExclusao);

        td1.innerText = funcionariosDados[i].IdFuncionario;
        td2.innerText = funcionariosDados[i].Nome;
        td3.innerText = funcionariosDados[i].Salario;
        td4.innerText = funcionariosDados[i].HorasSemanais;
        td5.innerText = funcionariosDados[i].NumAlunos;

        td6.append(btEd);
        td7.append(btEx);

        tr.append(td1, td2, td3, td4, td5, td6, td7);
        tbody.append(tr);
    }
}

function preencheFormParaEdicao(event) {
    const indice = event.target.getAttribute('data-indice-funcionario');
    document.querySelector('#id').value = funcionariosDados[indice].IdFuncionario;
    document.querySelector('#nome').value = funcionariosDados[indice].Nome;
    document.querySelector('#salario').value = funcionariosDados[indice].Salario;
    document.querySelector('#horasSemanais').value = funcionariosDados[indice].HorasSemanais;
    document.querySelector('#numAlunos').value = funcionariosDados[indice].NumAlunos;
}

function enviaDadosParaExclusao(event) {
    const id = event.target.getAttribute('data-id-funcionario');
    const dadosFuncionario = new FormData();
    dadosFuncionario.append('id', id);

    const opcoes = {
        method: 'post',
        body: dadosFuncionario
    };

    fetch('http://localhost/academia10/academia10-Back/API/Funcionario/Delete.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaFuncionarios();
        });
    window.location.reload(true);
}

function enviaDadosParaEdicao(event) {
    const dadosFuncionario = new FormData(document.querySelector('#editForm'));
    const opcoes = {
        method: 'post',
        body: dadosFuncionario
    };

    fetch('http://localhost/academia10/academia10-Back/API/Funcionario/Update.php', opcoes)
        .then(function (res) {
            return res.json();
        })
        .then(function (json) {
            alert(json.mensagem);
            carregaFuncionarios();
            document.querySelector('#editForm').reset();
        });
    window.location.reload(true);
}

document.querySelector('#editForm').addEventListener('submit', enviaDadosParaEdicao);

window.addEventListener('load', () => {
    carregaFuncionarios();
});
