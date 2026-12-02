document.addEventListener('DOMContentLoaded', function () {
    // 1. Impede o envio de formulários com campos obrigatórios preenchidos apenas com espaços em branco
    const formularios = document.querySelectorAll('form');
    formularios.forEach(function (form) {
        form.addEventListener('submit', function (event) {
            const camposObrigatorios = form.querySelectorAll('input[required], textarea[required], select[required]');

            for (const campo of camposObrigatorios) {
                const tipo = (campo.type || '').toLowerCase();
                if (tipo === 'checkbox' || tipo === 'radio' || tipo === 'file') {
                    continue;
                }

                if (campo.value.trim() === '') {
                    event.preventDefault();
                    alert('Preencha todos os campos obrigatórios sem deixar apenas espaços em branco.');
                    campo.focus();
                    return;
                }
            }
        });
    });

    // 2. Exige confirmação antes de acionar rotas de exclusão (links)
    const linksExcluir = document.querySelectorAll('a[href*="delete"], a[href*="excluir"], a[href*="deletar"]');
    linksExcluir.forEach(function (link) {
        link.addEventListener('click', function (event) {
            if (!link.hasAttribute('onclick')) {
                const confirmar = confirm('Tem certeza que deseja excluir este registro? Essa ação não pode ser desfeita.');
                if (!confirmar) {
                    event.preventDefault();
                }
            }
        });
    });

    // 3. Exige confirmação antes de enviar formulários de exclusão (POST)
    const formsExcluir = document.querySelectorAll('form[action*="delete"], form[action*="excluir"], form[action*="deletar"]');
    formsExcluir.forEach(function (form) {
        form.addEventListener('submit', function (event) {
            if (!form.hasAttribute('onsubmit')) {
                const confirmar = confirm('Tem certeza que deseja excluir este registro? Essa ação não pode ser desfeita.');
                if (!confirmar) {
                    event.preventDefault();
                }
            }
        });
    });
});