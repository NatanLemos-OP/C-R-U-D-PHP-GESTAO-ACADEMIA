function enviaDadosParaRegistro(event) {

    event.preventDefault();


    const novoUsuario = document.getElementById('username').value;
    const novaSenha = document.getElementById('password').value;


    const dadosRegistro = new FormData();
    dadosRegistro.append('username', novoUsuario);
    dadosRegistro.append('password', novaSenha);

    const opcoes = {
        method: 'POST',
        body: dadosRegistro
    };

    // Envia os dados para o script de registro no backend
    fetch('http://localhost/academia10/academia10-Back/API/Usuario/Novo.php', opcoes)
        .then(res => res.json())
        .then(function (json) {
            alert(json.mensagem);
            document.querySelector('form').reset();
        })
        .catch(function (error) {
            console.error('Erro:', error);
        });


}

document.querySelector('#btn-registrar').addEventListener('click', enviaDadosParaRegistro);
