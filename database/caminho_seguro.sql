-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2026 às 02:35
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
CREATE DATABASE IF NOT EXISTS caminho_seguro DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE caminho_seguro;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS alternativas;
DROP TABLE IF EXISTS perguntas_quiz;
DROP TABLE IF EXISTS quiz;
DROP TABLE IF EXISTS conteudo;
DROP TABLE IF EXISTS usuario;
SET FOREIGN_KEY_CHECKS = 1;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `caminho_seguro`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alternativas`
--

CREATE TABLE `alternativas` (
  `id_alternativa` int(11) NOT NULL,
  `texto_alternativa` varchar(255) NOT NULL,
  `status_alternativa` tinyint(1) NOT NULL,
  `explicacao_altern` varchar(255) NOT NULL,
  `id_pergunta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `alternativas`
--

INSERT INTO `alternativas` (`id_alternativa`, `texto_alternativa`, `status_alternativa`, `explicacao_altern`, `id_pergunta`) VALUES
(1, 'Atravessar em qualquer ponto da rua se não houver carros próximos.', 0, 'Incorreto: atravessar fora da faixa estando a menos de 50m dela contraria o Art. 69.', 1),
(2, 'Caminhar até a faixa de pedestres e atravessar com atenção.', 1, 'Correto! Garante maior visibilidade e segurança jurídica prevista no CTB.', 1),
(3, 'O pedestre que já iniciou a travessia sobre a faixa.', 1, 'Correto! O Art. 70 assegura prioridade absoluta ao pedestre na faixa não semaforizada.', 2),
(4, 'O automóvel que estiver trafegando na via principal.', 0, 'Incorreto: os condutores devem reduzir a velocidade e ceder passagem ao pedestre.', 2),
(5, 'No bordo da pista, no mesmo sentido dos carros.', 1, 'Correto! Facilita a visibilidade pelos motoristas e segue o fluxo da via.', 3),
(6, 'Na contramão, próximo ao meio-fio.', 0, 'Incorreto: circular na contramão aumenta o risco de colisão frontal.', 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `conteudo`
--

CREATE TABLE `conteudo` (
  `id_conteudo` int(11) NOT NULL,
  `textos` text NOT NULL,
  `infograficos` varchar(255) DEFAULT NULL,
  `videos` varchar(255) DEFAULT NULL,
  `palavras_chave` varchar(150) NOT NULL,
  `perfil_associado` varchar(30) NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `conteudo`
--

INSERT INTO `conteudo` (`id_conteudo`, `textos`, `infograficos`, `videos`, `palavras_chave`, `perfil_associado`, `id_usuario`) VALUES
(1, 'Conforme o Art. 69 do CTB, para cruzar a pista de rolamento o pedestre deve tomar precauções de segurança, observando a visibilidade, a distância e a velocidade dos veículos, utilizando sempre as faixas ou passagens destinadas a ele sempre que existirem a uma distância de até 50 metros.', 'https://www.gov.br/transportes/pt-br', 'https://youtube.com/shorts/XK3ag-OCiWE?si=3mKcCAUGwo1OD0Ps', 'faixa de pedestres, travessia, art 69, semaforo', 'Pedestre', 1),
(2, 'De acordo com o Art. 58 do CTB, nas vias urbanas e nas rurais de pista dupla, a circulação de bicicletas deve ocorrer, quando não houver ciclovia ou ciclofaixa, nos bordos da pista de rolamento, no mesmo sentido de circulação regulamentado para a via, com preferência sobre os veículos automotores.', 'https://mapasdajeh.com.br/transito/', 'https://youtu.be/XQUC8P9lvAY?si=cKwi5o-us_xkIq3r', 'bicicleta, ciclovia, bordo da pista, art 58', 'Ciclista', 1),
(3, 'Segundo o Art. 201 do CTB, deixar de guardar a distância lateral de um metro e cinquenta centímetros (1,50m) ao passar ou ultrapassar bicicleta configura infração média. Além disso, o Art. 38 exige atenção redobrada em rotatórias e conversões.', 'https://tse1.mm.bing.net/th/id/OIP.xhTBYzZ9a8uPCC4CHffCUAAAAA?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'https://www.youtube.com/watch?v=5ghnOKNbDro', 'distancia lateral, ciclista, rotatoria, art 201', 'Motorista', 1),
(4, 'De acordo com o Artigo 214 do Código de Trânsito Brasileiro (CTB), deixar de dar preferência de passagem a pedestres e veículos não motorizados que se encontrem na faixa de pedestres é infração gravíssima. O motorista deve sempre reduzir a velocidade e manter atenção redobrada nas proximidades de travessias, garantindo a segurança de todos na via pública.', 'https://www.instagram.com/p/DYvaJHSmmux/', 'https://www.instagram.com/reels/DOzDdqpDpcA/', 'respeito ao pedestre, faixa de pedestres, prioridade no trânsito, segurança viária', 'Motorista', 1),
(5, 'Segundo o Art. 70 do Código de Trânsito Brasileiro (CTB), os pedestres que estiverem atravessando a via sobre as faixas delimitadas para esse fim terão prioridade de passagem, exceto nos locais com sinalização semafórica, onde deverão ser respeitadas as disposições do Código. Nos locais em que houver semáforo de controle de passagem, será dada preferência aos pedestres que ainda não tenham concluído a travessia, mesmo em caso de mudança do sinal liberando os veículos.', 'https://www.instagram.com/p/DKgF2icsxWu/', 'https://www.instagram.com/reel/DTSTMbJDkSa/', 'prioridade, faixa sem semáforo, art 70, travessia segura', 'Pedestre', 1),
(6, 'Conforme o Art. 68 do CTB, é assegurada ao pedestre a utilização dos passeios ou passagens apropriadas das vias urbanas e dos acostamentos das vias rurais para circulação. Nos trechos urbanos em que não houver calçadas ou quando não for possível utilizá-las, a circulação de pedestres na pista de rolamento será feita com prioridade sobre os veículos, pelos bordos da pista e em fila única, exceto em locais proibidos pela sinalização.', 'https://pt.scribd.com/document/869493830/Mapa-mental-CTB', 'https://www.youtube.com/watch?v=JEsw7B6pKzE', 'calcada, acostamento, fila única, art 68, bordos da pista', 'Pedestre', 1),
(7, 'De acordo com o Art. 105, inciso VI, do CTB, são equipamentos obrigatórios das bicicletas: campainha, sinalização noturna dianteira, traseira, lateral e nos pedais, além de espelho retrovisor do lado esquerdo. Além disso, conforme o Art. 68, § 1º, o ciclista desmontado empurrando a bicicleta equipara-se ao pedestre em direitos e deveres, devendo adotar esse procedimento ao atravessar faixas de pedestres.', 'https://s2.glbimg.com/L0NOuPl9_P2XemydIakrlQyAl2M=/0x0:1920x1080/984x0/smart/filters:strip_icc()/i.s3.glbimg.com/v1/AUTH_59edd422c0c84a879bd37670ae4f538a/internal_photos/bs/2020/q/h/GWv0TDTt6FALwuASf0Zw/bike3-20200103105854.jpg', 'https://www.youtube.com/watch?v=l7MSXshBwY4', 'equipamentos obrigatórios, sinalização noturna, ciclista desmontado, art 105', 'Ciclista', 1),
(8, 'Segundo o Art. 59 do CTB, a circulação de bicicletas nos passeios só é permitida quando autorizada e devidamente sinalizada pelo órgão de trânsito responsável pela via. Em ciclovias e ciclofaixas, o ciclista possui espaço próprio e deve respeitar o sentido indicado pela sinalização, manter velocidade compatível com a segurança e redobrar a atenção nos cruzamentos.', 'https://tse4.mm.bing.net/th/id/OIP.KK3RE3KPYCvDJ3JiPP5PVwHaJ4?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'https://www.youtube.com/watch?v=IUFJuQQUFEw&msockid=6ce1d959eeb411f1a02e95774b775fcf', 'ciclovia, ciclofaixa, sinalização, passeio, art 59', 'Ciclista', 1),
(9, 'Conforme o Art. 65 do CTB, é obrigatório o uso do cinto de segurança para condutor e passageiros em todas as vias do território nacional. Além disso, dirigir segurando ou manuseando telefone celular (Art. 252, parágrafo único) é infração gravíssima, pois compromete a atenção e o tempo de reação do condutor. Respeitar os limites de velocidade regulamentados para cada via (Art. 218) é indispensável para prevenir sinistros de trânsito.', 'https://tse4.mm.bing.net/th/id/OIP._Jc86tW_SFsTZBM8tFKz3AHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'https://www.youtube.com/watch?v=O87Swl605KI', 'cinto de segurança, celular ao volante, velocidade, art 65, direção defensiva', 'Motorista', 1),
(10, 'De acordo com o Art. 69, incisos I a IV, do Código de Trânsito Brasileiro (CTB), onde não houver faixa ou passagem a menos de 50 metros, o pedestre deve atravessar a via no sentido perpendicular ao de seu eixo, buscando o trajeto mais curto e seguro. Nunca se deve ingressar na pista de rolamento saindo de trás de veículos estacionados ou obstáculos que impeçam a visibilidade pelos motoristas, devendo-se utilizar sempre passarelas ou passagens subterrâneas quando disponíveis.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbELtAZoujOD6WVWqk5smnHHyB_8D-vcqr8cl9eJF39LuXG9mD51mmXIxR&s=10', 'https://www.youtube.com/shorts/x_V5NmbTlTE', 'travessia perpendicular, passarela, veículos estacionados, art 69', 'Pedestre', 1),
(11, 'Conforme o Art. 254 do CTB, é proibido ao pedestre permanecer ou andar nas pistas de rolamento, exceto para cruzá-las onde for permitido. Também é vedado cruzar a via em viadutos, pontes ou túneis — salvo onde exista permissão sinalizada —, atravessar dentro das áreas de cruzamento ou desobedecer à sinalização de trânsito específica, condutas que colocam em risco a integridade física do pedestre e a fluidez da via.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWw8RndFbzjSUz4CADiGCOtvHP5N5rw8Ks0dQ6q-0pCX9ygpV5pfwdJ6ys&s=10', 'https://www.youtube.com/watch?v=AjCq8HqEfCw', 'proibições, viadutos, pontes, sinalização, art 254', 'Pedestre', 1),
(12, 'Segundo o Art. 89 do CTB, as ordens do agente de trânsito prevalecem sobre as normas de circulação e outros sinais, inclusive sobre o semáforo. Ao atravessar cruzamentos fiscalizados por agentes, o pedestre deve observar atentamente os gestos e sinais sonoros (apito) emitidos pela autoridade e aguardar a imobilização completa dos veículos antes de iniciar a travessia.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6XAuMz29L2q_8LvlQMA_ihuJosaBnNjeCYEzU-xnxu8TaQjXcOv4ATd5d&s=10', 'https://www.youtube.com/watch?v=w5zKu4Fz2UY', 'agente de transito, hierarquia, sinalização, semáforo, art 89', 'Pedestre', 1),
(13, 'De acordo com o Art. 96 do CTB, a bicicleta é classificada oficialmente como um veículo de propulsão humana. Por essa razão, o ciclista possui direitos e deveres semelhantes aos dos demais condutores, devendo respeitar a sinalização semafórica (não avançando o sinal vermelho, conforme o Art. 208), obedecer às placas de parada obrigatória (\"PARE\") e sinalizar com o braço antes de realizar conversões ou mudanças de direção.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLh0f7NDh5wj_-BfpaquLJVRUOvuEAqVN6UmNmzq4XDw&s=10', 'https://www.youtube.com/watch?v=c7LWUxu2TdU', 'bicicleta veiculo, sinal vermelho, parada obrigatória, art 96, art 208', 'Ciclista', 1),
(14, 'Conforme o Art. 255 do CTB, conduzir bicicleta em passeios onde não seja permitida a circulação desta, ou de forma agressiva, coloca em risco os pedestres e configura infração de trânsito. Para uma pedalada defensiva, o ciclista deve manter ambas as mãos no guidão (retirando uma apenas para indicar manobras), evitar ziguezagues entre automóveis e jamais pegar carona segurando-se em veículos em movimento.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQjRN0Ut55m4l-WP0xAa7omJqEmNHJingSNJGQ0aXPSjA&s=10', 'https://www.youtube.com/watch?v=gHOS1KxqBUc', 'condução segura, passeio, guidão, art 255, equilíbrio', 'Ciclista', 1),
(15, 'Segundo o Art. 29, § 2º, do CTB, na ordem de responsabilidade no trânsito, os veículos de maior porte são sempre responsáveis pela segurança dos menores, e os motorizados pelos não motorizados. Ainda assim, como medida essencial de autoproteção, o ciclista deve evitar posicionar-se nos pontos cegos de ônibus e caminhões, especialmente próximo a esquinas e rotatórias onde esses veículos realizam conversões abertas.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStEkyqTVBsOLUL7Q7nnDcugYCCVWbhvDMCxq94Q-yBB1ZYbC33AmJBmC_k&s=10', 'https://www.instagram.com/reels/DWTXwCeiB7U/', 'pontos cegos, hierarquia, veículos maiores, art 29, segurança', 'Ciclista', 1),
(16, 'De acordo com o Art. 165 do CTB, dirigir sob a influência de álcool ou de qualquer outra substância psicoativa que determine dependência é infração gravíssima, penalizada com multa multiplicada por dez vezes, suspensão do direito de dirigir por 12 meses e recolhimento do documento de habilitação. O álcool reduz os reflexos, prejudica a noção de distância e compromete a tomada de decisão ao volante.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfBCXwmcbwwotg9BCmiIjsM3u-1AncuU_5leV45i4L4w&s=10', 'https://www.youtube.com/watch?v=b5wG0u1s4PM', 'lei seca, álcool, direção responsável, art 165, infração gravíssima', 'Motorista', 1),
(17, 'Conforme o Art. 29, inciso II, e o Art. 192 do CTB, o condutor deve guardar distância de segurança lateral e frontal entre o seu e os demais veículos, considerando a velocidade, as condições climáticas e o estado da pista. Sob chuva intensa ou neblina, o motorista deve reduzir a velocidade para evitar a aquaplanagem, acionar os faróis baixos e ampliar o espaço em relação ao veículo da frente.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIKFUbmHCUcFDV4aHoLRzkLsZ860p9BjxkKywY7HhwnA&s=10', 'https://www.facebook.com/AutoClique/videos/fica-a-dica-o-que-diz-o-artigo-192-do-ctb-deixar-de-guardar-distância-de-seguran/1006973330318548/', 'distancia de seguimento, chuva, aquaplanagem, art 29, art 192', 'Motorista', 1),
(18, 'Segundo o Art. 196 do CTB, deixar de indicar com antecedência, mediante gesto regulamentar de braço ou luz indicadora de direção (seta), o início da marcha, a parada do veículo ou a mudança de direção e de faixa é infração grave. Além disso, o Art. 220, inciso XIII, determina que o motorista deve obrigatoriamente reduzir a velocidade de forma compatível com a segurança ao ultrapassar ciclistas.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQhBmyMiX0v_89IG-1B6BM1jAGAcc1UqznTkDPkBi1wQ&s=10', 'https://www.youtube.com/watch?v=EehywzKXd6k', 'seta, mudança de faixa, ultrapassagem, ciclista, art 196, art 220', 'Motorista', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `perguntas_quiz`
--

CREATE TABLE `perguntas_quiz` (
  `id_pergunta` int(11) NOT NULL,
  `texto_pergunta` varchar(255) NOT NULL,
  `pontuacao` float NOT NULL,
  `explicacao` varchar(255) NOT NULL,
  `id_quiz` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `perguntas_quiz`
--

INSERT INTO `perguntas_quiz` (`id_pergunta`, `texto_pergunta`, `pontuacao`, `explicacao`, `id_quiz`) VALUES
(1, 'Quando existe uma faixa de pedestres a menos de 50 metros, o que determina o Art. 69 do CTB?', 5, 'O Art. 69 do CTB estabelece que o pedestre é obrigado a utilizar a faixa ou passagem destinada a ele sempre que estiver a até 50 metros.', 1),
(2, 'Em uma faixa de pedestres sem semáforo, quem possui preferência de passagem segundo o Art. 70 do CTB?', 5, 'Os pedestres que já estiverem atravessando a via sobre as faixas delimitadas têm prioridade de passagem, devendo os veículos parar.', 1),
(3, 'Em uma rua sem ciclovia ou ciclofaixa, como o ciclista deve circular segundo o Art. 58 do CTB?', 10, 'A bicicleta deve circular nos bordos da pista de rolamento e no mesmo sentido de circulação dos veículos.', 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `quiz`
--

CREATE TABLE `quiz` (
  `id_quiz` int(11) NOT NULL,
  `quant_perguntas` int(11) NOT NULL,
  `nivel_dificuldade` int(11) NOT NULL,
  `pontuacao_total` float NOT NULL,
  `perfil_associado` varchar(30) NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `quiz`
--

INSERT INTO `quiz` (`id_quiz`, `quant_perguntas`, `nivel_dificuldade`, `pontuacao_total`, `perfil_associado`, `id_usuario`) VALUES
(1, 2, 1, 10, 'Pedestre', 1),
(2, 1, 2, 10, 'Ciclista', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `data_nascimento` date NOT NULL,
  `perfil_interesse` varchar(30) NOT NULL,
  `tipo_usuario` varchar(20) NOT NULL DEFAULT 'comum'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nome`, `email`, `senha`, `cpf`, `data_nascimento`, `perfil_interesse`, `tipo_usuario`) VALUES
(1, 'Administrador Caminho Seguro', 'admin@caminhoseguro.com', 'e10adc3949ba59abbe56e057f20f883e', '00000000000', '2000-01-01', 'Motorista', 'admin'),
(2, 'Estudante Exemplo', 'aluno@caminhoseguro.com', 'e10adc3949ba59abbe56e057f20f883e', '11111111111', '2009-04-15', 'Pedestre', 'comum'),
(3, 'Sarah Victoria Soares Farias', 'sarinhahcrf@gmail.com', '6f7b2d04852be29e1e360238cbeba5a3', '07683114545', '2009-12-26', 'Motorista', 'comum');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `alternativas`
--
ALTER TABLE `alternativas`
  ADD PRIMARY KEY (`id_alternativa`),
  ADD KEY `fk_alternativa_pergunta` (`id_pergunta`);

--
-- Índices de tabela `conteudo`
--
ALTER TABLE `conteudo`
  ADD PRIMARY KEY (`id_conteudo`),
  ADD KEY `fk_conteudo_usuario` (`id_usuario`);

--
-- Índices de tabela `perguntas_quiz`
--
ALTER TABLE `perguntas_quiz`
  ADD PRIMARY KEY (`id_pergunta`),
  ADD KEY `fk_pergunta_quiz` (`id_quiz`);

--
-- Índices de tabela `quiz`
--
ALTER TABLE `quiz`
  ADD PRIMARY KEY (`id_quiz`),
  ADD KEY `fk_quiz_usuario` (`id_usuario`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `alternativas`
--
ALTER TABLE `alternativas`
  MODIFY `id_alternativa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `conteudo`
--
ALTER TABLE `conteudo`
  MODIFY `id_conteudo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `perguntas_quiz`
--
ALTER TABLE `perguntas_quiz`
  MODIFY `id_pergunta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `quiz`
--
ALTER TABLE `quiz`
  MODIFY `id_quiz` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `alternativas`
--
ALTER TABLE `alternativas`
  ADD CONSTRAINT `fk_alternativa_pergunta` FOREIGN KEY (`id_pergunta`) REFERENCES `perguntas_quiz` (`id_pergunta`) ON DELETE CASCADE;

--
-- Restrições para tabelas `conteudo`
--
ALTER TABLE `conteudo`
  ADD CONSTRAINT `fk_conteudo_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE;

--
-- Restrições para tabelas `perguntas_quiz`
--
ALTER TABLE `perguntas_quiz`
  ADD CONSTRAINT `fk_pergunta_quiz` FOREIGN KEY (`id_quiz`) REFERENCES `quiz` (`id_quiz`) ON DELETE CASCADE;

--
-- Restrições para tabelas `quiz`
--
ALTER TABLE `quiz`
  ADD CONSTRAINT `fk_quiz_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
