
function enviaDadosParaInclusao(event) {
 
    const dados = new FormData(document.querySelector('form'));
    const opcoes = {
        method: 'post',
        body: dados
    };
    fetch('http://localhost/academia10/academia10-Back/API/Cliente/Novo.php', opcoes)
    .then(function(res){
        return res.json();
    })
    .then(function(json){
        alert(json.mensagem);
        document.querySelector('form').reset();
    });
    window.location.href = '../View/Cliente/Lista.html';
  
}

document.querySelector('#btn-cadastrar').addEventListener('click', enviaDadosParaInclusao);