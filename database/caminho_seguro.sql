-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2026 às 14:46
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
(6, 'Na contramão, próximo ao meio-fio.', 0, 'Incorreto: circular na contramão aumenta o risco de colisão frontal.', 3),
(7, 'Buzinar para alertar o pedestre e manter a velocidade da via.', 0, 'Incorreto: o motorista deve reduzir a velocidade e parar o veículo, nunca intimidar o pedestre.', 4),
(8, 'Reduzir a velocidade e dar preferência de passagem ao pedestre na faixa.', 1, 'Correto! Garantir a prioridade do pedestre na faixa é obrigação legal prevista no Art. 214 do CTB.', 4),
(9, 'Parar apenas se houver semáforo vermelho no local.', 0, 'Incorreto: mesmo em faixas sem semáforo, a preferência é sempre do pedestre.', 4),
(10, '0,50 metro (cinquenta centímetros).', 0, 'Incorreto: essa distância é insuficiente e coloca o ciclista em risco de queda.', 5),
(11, '1,00 metro (um metro).', 0, 'Incorreto: o Código de Trânsito Brasileiro exige uma margem lateral maior.', 5),
(12, '1,50 metro (um metro e cinquenta centímetros).', 1, 'Correto! Guardar 1,50m de distância lateral é obrigatório pelo Art. 201 do CTB.', 5),
(13, 'No banco traseiro, utilizando dispositivo de retenção adequado à idade e altura.', 1, 'Correto! O uso de bebê-conforto, cadeirinha ou assento de elevação no banco traseiro protege a criança em frenagens e colisões.', 6),
(14, 'No banco dianteiro, utilizando apenas o cinto de segurança comum.', 0, 'Incorreto: o cinto comum sem assento adequado pode causar lesões graves no pescoço e abdômen da criança.', 6),
(15, 'No colo de um adulto no banco traseiro, sem cinto de segurança.', 0, 'ncorreto: transportar crianças no colo é infração gravíssima e extremamente perigosa.', 6);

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
(18, 'Segundo o Art. 196 do CTB, deixar de indicar com antecedência, mediante gesto regulamentar de braço ou luz indicadora de direção (seta), o início da marcha, a parada do veículo ou a mudança de direção e de faixa é infração grave. Além disso, o Art. 220, inciso XIII, determina que o motorista deve obrigatoriamente reduzir a velocidade de forma compatível com a segurança ao ultrapassar ciclistas.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQhBmyMiX0v_89IG-1B6BM1jAGAcc1UqznTkDPkBi1wQ&s=10', 'https://www.youtube.com/watch?v=EehywzKXd6k', 'seta, mudança de faixa, ultrapassagem, ciclista, art 196, art 220', 'Motorista', 1),
(19, 'Conforme o Art. 68, § 3º, do Código de Trânsito Brasileiro (CTB), nas vias rurais (estradas e rodovias) onde não houver acostamento ou não for possível utilizá-lo, o pedestre deve caminhar pelos bordos da pista, em fila única e obrigatoriamente em sentido contrário ao deslocamento dos veículos. Essa regra permite que o pedestre enxergue os automóveis que vêm de frente e consiga se afastar com antecedência em situações de risco.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZ7XpIuV6G9yuPvrUET75wfe3ERgrJWAA1rAkzarg_Sj0DsoVrffx9CXA&s=10', 'https://www.youtube.com/watch?v=2CzzJgGBJIc', 'via rural, sentido contrario, visibilidade, fila única, art 68', 'Pedestre', 1),
(20, 'De acordo com as normas de sinalização semafórica do CTB (Art. 44 e Anexo II), o foco luminoso exclusivo para pedestres possui três indicações: o boneco verde autoriza o início da travessia; o boneco vermelho intermitente (piscante) indica que o tempo está acabando, proibindo o início de novas travessias e orientando quem já está na faixa a concluir o trajeto com agilidade; e o boneco vermelho fixo proíbe totalmente a travessia.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRIBRzN6NltpUXnvP4z8MFgRg4wltY6TJqeTPTkB4QEw&s=10', 'https://www.youtube.com/watch?v=VjcmhSDwlz4', 'semáforo de pedestre, vermelho intermitente, tempo de travessia, anexo II, art 44', 'Pedestre', 1),
(21, 'Segundo o Art. 49 do CTB, o embarque e o desembarque de passageiros devem ocorrer sempre pelo lado da calçada, exceto para o condutor. Ao utilizar o transporte coletivo, o pedestre deve aguardar o ônibus sobre o passeio (nunca na pista) e, após descer, esperar o veículo deixar o ponto antes de atravessar a rua, evitando atravessar pela frente ou por trás do ônibus onde a visibilidade dos demais motoristas fica bloqueada.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTD0j8nCvGpZIq5lXczxq9OGfi6PPTz8pjoFbLL19yzw&s=10', 'https://www.facebook.com/CanalManualDoTransito/videos/siga-carlão-autoridade-no-trânsito-o-que-diz-o-ctb-art-49-o-condutor-e-os-passag/4346307248923505/', 'embarque, desembarque, ônibus, ponto cego, calçada, art 49', 'Pedestre', 1),
(22, 'Conforme o Art. 29, inciso VII, do CTB, os veículos destinados a socorro de incêndio e salvamento, os de polícia, os de fiscalização de trânsito e as ambulâncias gozam de livre circulação e prioridade de passagem quando estiverem com os dispositivos sonoros (sirene) e luminosos acionados. Ao ouvir ou avistar esses veículos em atendimento de urgência, o pedestre deve aguardar na calçada e não iniciar a travessia até a passagem completa da viatura.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST-mOCk5xxcsalApd1Ra-FYoNIFSAOEJVd-NadyW7K0Q&s=10', 'https://www.youtube.com/watch?v=Zo-hm72GfO4', 'ambulância, bombeiros, sirene, emergência, passagem livre, art 29', 'Pedestre', 1),
(23, 'De acordo com o Art. 244, § 2º, alínea \"a\", do CTB, é proibido transitar com bicicleta em vias de trânsito rápido ou rodovias, salvo nos trechos dotados de acostamento ou faixas de rolamento próprias para ciclistas. Nessas vias, a elevada velocidade dos veículos automotores torna o compartilhamento da pista extremamente perigoso, configurando infração média sujeita à remoção da bicicleta.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_sJpcGikG8e7vRs6YixHRVhwmVquZ44yMHM-WG8OqfxZglW3B3vwcow0&s=10', NULL, 'via de transito rápido, rodovia, acostamento, proibição, art 244', 'Ciclista', 1),
(24, 'Conforme o Art. 58, parágrafo único, do CTB, a circulação de bicicletas no sentido contrário ao fluxo dos veículos automotores só é permitida quando a via for dotada de ciclofaixa devidamente autorizada e sinalizada pelo órgão de trânsito. Fora dessas estruturas exclusivas, pedalar na contramão coloca o ciclista em rota de colisão frontal e reduz o tempo de reação dos motoristas em saídas de garagem e esquinas.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkQldMjrf-kV2SjjiPX_YOMfs1Mp0cwsQInIO7wxf4Kg&s=10', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkQldMjrf-kV2SjjiPX_YOMfs1Mp0cwsQInIO7wxf4Kg&s=10', 'contrafluxo, ciclofaixa, sentido contrário, sinalização, art 58', 'Ciclista', 1),
(25, 'Segundo o Art. 27 do CTB, antes de colocar qualquer veículo em circulação nas vias públicas, o condutor deve verificar a existência e as boas condições de funcionamento dos equipamentos de uso obrigatório, como sistema de freios, calibragem dos pneus e dispositivos refletivos. Além disso, o uso de capacete ciclístico e roupas claras ou refletivas no período noturno aumenta significativamente a visibilidade e reduz o risco de lesões graves.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1hIkmZFMUSjlNzx9Wnt2nw5XmsP1kkawfWXtoqG0_og&s=10', 'https://www.facebook.com/CETSaoPaulo/videos/vai-pedalar-fique-atento-a-equipamentos-e-acessórios-para-bicicleta-que-proporci/929263130240323/', 'manutenção preventiva, freios, capacete, roupas refletivas, art 27', 'Ciclista', 1),
(26, 'De acordo com o Art. 252, incisos V e VI, do CTB, é proibido conduzir veículos utilizando fones nos ouvidos conectados a aparelhagem sonora ou manuseando telefone celular. Como a bicicleta é um veículo (Art. 96), o ciclista depende da audição para perceber a aproximação de carros, buzinas e sirenes, além de precisar das duas mãos livres no guidão para manter o equilíbrio e acionar os freios rapidamente.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSx1cktBD2MeaxOJRXKj3CyLKFnxhimjZb3G9JoOAjYlw&s=10', 'https://www.facebook.com/Comprecar/videos/é-permitido-dirigir-com-fone-de-ouvido-o-código-de-trânsito-proíbe-o-uso-de-fone/24185476014405426/', 'fones de ouvido, celular, atenção auditiva, distração, art 252', 'Ciclista', 1),
(27, 'Conforme os Arts. 64 e 168 do CTB, crianças com idade inferior a 10 anos que não tenham atingido 1,45 m de altura devem ser transportadas nos bancos traseiros, utilizando individualmente cinto de segurança ou dispositivo de retenção adequado à faixa etária (bebê-conforto, cadeirinha ou assento de elevação). Descumprir essa norma é infração gravíssima e expõe a criança a riscos severos em colisões ou frenagens bruscas.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBytz5v6Gpxra-rFB4pSp2ZVGZwRIgNW5NOJm0ysKs_Q&s=10', 'https://www.instagram.com/reels/DZadqE9oUQI/', 'transporte de crianças, cadeirinha, banco traseiro, retenção, art 64, art 168', 'Motorista', 1),
(28, 'De acordo com o Art. 40, inciso I e parágrafo único, do CTB, o condutor deve manter acesos os faróis do veículo, utilizando luz baixa, durante a noite e também durante o dia nos túneis e sob chuva, neblina ou cerração. Além disso, nas rodovias de pista simples situadas fora dos perímetros urbanos, os veículos que não possuem luzes de rodagem diurna (DRL) devem manter os faróis baixos acesos mesmo durante o dia.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSn1Ao7MBLBuI4phRDtUfHqQ9CNYzHeiHoNhpfT8JaX1A&s=10', 'https://www.instagram.com/reels/C8nAIexxaVz/', 'farol baixo, rodovia pista simples, tuneis, visibilidade, art 40, art 250', 'Motorista', 1),
(29, 'Segundo o Art. 189 do CTB, deixar de dar passagem aos veículos precedidos de batedores, de socorro de incêndio e salvamento, de polícia, de operação de trânsito e às ambulâncias, quando em serviço de urgência e devidamente identificados por dispositivos sonoros e luminosos, é infração gravíssima. O motorista deve deslocar o veículo para a direita e aguardar a passagem, além de reduzir a velocidade nas proximidades de escolas e hospitais (Art. 220, XIV).', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfN2FaOL-iczbkHeUd5EGdVdKaRKIAC9S_ZRgNu7u0rZiXcxorH7rW7A0&s=10', 'https://www.instagram.com/reels/DWCqQkmjt8S/', 'veiculo de emergência, ambulância, área escolar, passagem livre, art 189, art 220', 'Motorista', 1),
(30, 'Conforme os Arts. 32, 33 e 203 do CTB, é proibido ultrapassar veículos em pontes, viadutos, travessias de pedestres, curvas e aclives sem visibilidade suficiente, bem como em trechos sinalizados com linha dupla ou simples contínua amarela. Forçar passagem entre veículos ou ultrapassar pela contramão em locais proibidos constitui infração gravíssima e está entre as principais causas de colisões frontais nas rodovias.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSCON6JRncmMfXqdZdFn3ZOP_uP76qXMWJdfnd9U3gBtQ&s=10', 'https://www.youtube.com/watch?v=V-aNhp8W-TA', 'ultrapassagem proibida, faixa continua, curva, visibilidade, art 32, art 203', 'Motorista', 1);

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
(3, 'Em uma rua sem ciclovia ou ciclofaixa, como o ciclista deve circular segundo o Art. 58 do CTB?', 10, 'A bicicleta deve circular nos bordos da pista de rolamento e no mesmo sentido de circulação dos veículos.', 2),
(4, 'De acordo com o Art. 214 do CTB, qual deve ser a conduta do motorista ao se aproximar de uma faixa de pedestres com pessoas atravessando?', 10, 'O Art. 214 do CTB classifica como infração gravíssima deixar de dar preferência de passagem a pedestres e veículos não motorizados que se encontrem na faixa.', 3),
(5, 'Segundo o Art. 201 do CTB, qual é a distância lateral mínima que o motorista deve guardar ao passar ou ultrapassar uma bicicleta?', 10, 'O Art. 201 determina a distância lateral mínima de 1,50m ao passar ou ultrapassar bicicletas, evitando deslocamento de ar e colisões laterais.', 3),
(6, 'Conforme o Art. 64 do CTB, como devem ser transportadas crianças com menos de 10 anos de idade que ainda não atingiram 1,45 m de altura?', 10, 'Crianças abaixo de 10 anos e com menos de 1,45m devem viajar no banco traseiro com dispositivo de retenção adequado à idade e altura.', 3);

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
(2, 1, 2, 10, 'Ciclista', 1),
(3, 3, 2, 30, 'Motorista', 1);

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
  MODIFY `id_alternativa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `conteudo`
--
ALTER TABLE `conteudo`
  MODIFY `id_conteudo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `perguntas_quiz`
--
ALTER TABLE `perguntas_quiz`
  MODIFY `id_pergunta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `quiz`
--
ALTER TABLE `quiz`
  MODIFY `id_quiz` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
