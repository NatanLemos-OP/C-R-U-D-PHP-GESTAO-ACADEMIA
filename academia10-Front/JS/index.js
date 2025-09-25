window.addEventListener('load', function () {
    const formulario = document.querySelector('.login-form');
   
    formulario.addEventListener('submit', function (evento) {
        // Impede o envio do formulário
        evento.preventDefault();
       
        // Obtém os valores dos campos de usuário e senha
        const usuario = document.getElementById('username').value;
        const senha = document.getElementById('password').value;
        
        // Realiza validação básica (você pode adicionar mais validações conforme necessário)

        const dadosFormulario = new FormData(formulario);
        fetch('http://localhost/academia10/academia10-Back/API/Usuario/autentification.php', {
            method: 'POST',
            body: dadosFormulario,
        })
            .then(resposta => resposta.json())
            .then(dados => {
                // Manipule a resposta de autenticação
                if (dados.autenticado) {
                    // Redirecione para a página do menu ou realize outras ações
                    window.location.href = './View/Menu.html';
                } else {
                    alert('Autenticação falhou. Verifique suas credenciais.');
                }
            })
            .catch(erro => {
                console.error('Erro:', erro);
            });


        formulario.submit();

    });
});