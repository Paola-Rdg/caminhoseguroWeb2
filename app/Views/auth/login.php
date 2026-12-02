<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$erro = $data['erro'] ?? $_SESSION['erro'] ?? null;
$sucesso = $data['sucesso'] ?? $_SESSION['sucesso'] ?? null;
unset($_SESSION['erro'], $_SESSION['sucesso']);
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Caminho Seguro Web</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="/caminhoseguroWeb2/public/css/style.css">
    <style>
        body {
            background: linear-gradient(135deg, #1b4965 0%, #2c7da0 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card-login {
            border: none;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }
        body.high-contrast {
            background: #000000 !important;
            color: #ffff00 !important;
        }
        body.high-contrast .card-login {
            background-color: #111111 !important;
            border: 2px solid #ffff00 !important;
            color: #ffff00 !important;
        }
        body.high-contrast .form-control {
            background-color: #000000 !important;
            color: #ffff00 !important;
            border-color: #ffff00 !important;
        }
        body.high-contrast .btn-primary {
            background-color: #ffff00 !important;
            color: #000000 !important;
            border-color: #ffff00 !important;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card card-login p-4">
                <div class="card-body">
                    <div class="text-center mb-4">
                        <img src="/caminhoseguroWeb2/public/img/logo.png" alt="Logo Caminho Seguro Web" style="max-height: 70px;" onerror="this.style.display='none'">
                        <h4 class="mt-3 font-weight-bold text-dark">Caminho Seguro Web</h4>
                        <p class="text-muted small">Acesse sua conta para participar dos quizzes e trilhas</p>
                    </div>

                    <?php if (!empty($erro)): ?>
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle mr-1"></i>
                            <?= htmlspecialchars($erro, ENT_QUOTES, 'UTF-8') ?>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Fechar">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                    <?php endif; ?>

                    <?php if (!empty($sucesso)): ?>
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="fas fa-check-circle mr-1"></i>
                            <?= htmlspecialchars($sucesso, ENT_QUOTES, 'UTF-8') ?>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Fechar">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                    <?php endif; ?>

                    <form action="/caminhoseguroWeb2/auth/login" method="POST">
                        <div class="form-group">
                            <label for="email" class="font-weight-bold">E-mail</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                </div>
                                <input type="email" class="form-control" id="email" name="email" placeholder="seuemail@exemplo.com" required autofocus>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="senha" class="font-weight-bold">Senha</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                </div>
                                <input type="password" class="form-control" id="senha" name="senha" placeholder="Digite sua senha" required>
                                <div class="input-group-append">
                                    <button class="btn btn-outline-secondary" type="button" id="btnToggleSenha" title="Mostrar ou ocultar senha">
                                        <i class="fas fa-eye" id="iconeSenha"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary btn-block font-weight-bold py-2 mt-4">
                            <i class="fas fa-sign-in-alt mr-1"></i> Entrar
                        </button>
                    </form>

                    <hr class="my-4">

                    <div class="text-center">
                        <p class="small mb-2">
                            Ainda não possui cadastro?
                            <a href="/caminhoseguroWeb2/auth/register" class="font-weight-bold">Criar conta</a>
                        </p>
                        <a href="/caminhoseguroWeb2/" class="small text-muted">
                            <i class="fas fa-arrow-left mr-1"></i> Voltar para a página inicial
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="/caminhoseguroWeb2/public/js/validacoes.js"></script>
<script src="/caminhoseguroWeb2/public/js/acessibilidade.js"></script>
<script>
document.getElementById('btnToggleSenha').addEventListener('click', function () {
    const campoSenha = document.getElementById('senha');
    const icone = document.getElementById('iconeSenha');

    if (campoSenha.type === 'password') {
        campoSenha.type = 'text';
        icone.classList.remove('fa-eye');
        icone.classList.add('fa-eye-slash');
    } else {
        campoSenha.type = 'password';
        icone.classList.remove('fa-eye-slash');
        icone.classList.add('fa-eye');
    }
});
</script>
</body>
</html>