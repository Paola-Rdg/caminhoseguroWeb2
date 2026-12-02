document.addEventListener('DOMContentLoaded', function () {
    const corpo = document.body;
    const botoesContraste = document.querySelectorAll('#btn-alto-contraste, #btnAltoContraste, .btn-alto-contraste, [data-toggle="alto-contraste"]');

    // Reaplica automaticamente o modo alto contraste se estava ativado na navegação anterior
    if (localStorage.getItem('modoAltoContraste') === 'ativo') {
        corpo.classList.add('high-contrast');
        botoesContraste.forEach(function (botao) {
            botao.setAttribute('aria-pressed', 'true');
        });
    }

    // Alterna o estado e salva a preferência no localStorage do navegador
    botoesContraste.forEach(function (botao) {
        botao.addEventListener('click', function (event) {
            event.preventDefault();
            corpo.classList.toggle('high-contrast');

            const ativo = corpo.classList.contains('high-contrast');
            if (ativo) {
                localStorage.setItem('modoAltoContraste', 'ativo');
                botao.setAttribute('aria-pressed', 'true');
            } else {
                localStorage.removeItem('modoAltoContraste');
                botao.setAttribute('aria-pressed', 'false');
            }
        });
    });
});