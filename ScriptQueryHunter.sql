CREATE DATABASE IF NOT EXISTS QueryHunter;
USE QueryHunter;

-- 1. Tabela guilda
CREATE TABLE guilda (
    idGuilda INT PRIMARY KEY AUTO_INCREMENT,
    nomeGuilda VARCHAR(45),
    baseGuilda VARCHAR(45)
);

-- 2. Tabela cacador
CREATE TABLE cacador (
    idCacador INT PRIMARY KEY AUTO_INCREMENT,
    nomeCacador VARCHAR(45),
    hpCacador INT,
    generoCacador VARCHAR(10),
    fkGuilda INT,
    CONSTRAINT fkCacadorGuilda FOREIGN KEY (fkGuilda) REFERENCES guilda(idGuilda)
);

-- 3. Tabela amigato
CREATE TABLE amigato (
    idPalico INT PRIMARY KEY AUTO_INCREMENT,
    nomeAmigato VARCHAR(45),
    fkCacador INT,
    CONSTRAINT fkAmigatoCacador FOREIGN KEY (fkCacador) REFERENCES cacador(idCacador)
);

-- 4. Tabela arma 
CREATE TABLE arma (
    idArma INT PRIMARY KEY AUTO_INCREMENT,
    nomeArma VARCHAR(50),
    atkArma INT,
    tipoArma VARCHAR(10),
    elementoArma VARCHAR(45)
);

-- 5. Tabela associativa armaCacador 
CREATE TABLE armaCacador (
    fkArma INT,
    fkCacador INT,
    PRIMARY KEY (fkArma, fkCacador),
    CONSTRAINT fkArmaCacadorArma FOREIGN KEY (fkArma) REFERENCES arma(idArma),
    CONSTRAINT fkArmaCacadorCacador FOREIGN KEY (fkCacador) REFERENCES cacador(idCacador)
);

-- 6. Tabela armadura
CREATE TABLE armadura (
    idArmadura INT PRIMARY KEY AUTO_INCREMENT,
    nomeArmadura VARCHAR(45),
    defesaArmadura INT
);

-- 7. Tabela associativa armaduraCacador 
CREATE TABLE armaduraCacador (
    fkArmadura INT,
    fkCacador INT,
    PRIMARY KEY (fkArmadura, fkCacador),
    CONSTRAINT fkArmaduraCacadorArmadura FOREIGN KEY (fkArmadura) REFERENCES armadura(idArmadura),
    CONSTRAINT fkArmaduraCacadorCacador FOREIGN KEY (fkCacador) REFERENCES cacador(idCacador)
);

-- 8. Tabela mapa 
CREATE TABLE mapa (
    idMapa INT PRIMARY KEY AUTO_INCREMENT,
    nomeMapa VARCHAR(45),
    categoriaMapa VARCHAR(30),
    climaMapa VARCHAR(30)
);

-- 9. Tabela monstro
CREATE TABLE monstro (
    idMonstro INT PRIMARY KEY AUTO_INCREMENT,
    nomeMonstro VARCHAR(45),
    especieMonstro VARCHAR(45),
    elementoMonstro VARCHAR(45),
    hpMonstro INT,
    atkMonstro INT,
    descricaoMonstro VARCHAR(100)
);

-- 10. Tabela associativa mapasMonstro 
CREATE TABLE mapasMonstro (
    fkMapa INT,
    fkMonstro INT,
    PRIMARY KEY (fkMapa, fkMonstro),
    CONSTRAINT fkMapasMonstroMapa FOREIGN KEY (fkMapa) REFERENCES mapa(idMapa),
    CONSTRAINT fkMapasMonstroMonstro FOREIGN KEY (fkMonstro) REFERENCES monstro(idMonstro)
);

-- 11. Tabela missao 
CREATE TABLE missao (
    idMissao INT PRIMARY KEY AUTO_INCREMENT,
    nomeMissao VARCHAR(45),
    descricaoMissao VARCHAR(300),
    urgenciaMissao VARCHAR(20),
    duracaoMinutosMissao INT,
    recompensaMissao INT,
    fkMapa INT,
    CONSTRAINT fkMissaoMapa FOREIGN KEY (fkMapa) REFERENCES mapa(idMapa)
);

-- 12. Tabela associativa monstrosMissao
CREATE TABLE monstrosMissao (
    fkMonstro INT,
    fkMissao INT,
    PRIMARY KEY (fkMonstro, fkMissao),
    CONSTRAINT fkMonstrosMissaoMonstro FOREIGN KEY (fkMonstro) REFERENCES monstro(idMonstro),
    CONSTRAINT fkMonstrosMissaoMissao FOREIGN KEY (fkMissao) REFERENCES missao(idMissao)
);

-- 13. Tabela associativa grupoMissao 
CREATE TABLE grupoMissao (
    idGrupoMissao INT AUTO_INCREMENT,
    fkCacador INT,
    fkMissao INT,
    PRIMARY KEY (idGrupoMissao, fkCacador, fkMissao),
    CONSTRAINT fkGrupoMissaoCacador FOREIGN KEY (fkCacador) REFERENCES cacador(idCacador),
    CONSTRAINT fkGrupoMissaoMissao FOREIGN KEY (fkMissao) REFERENCES missao(idMissao)
);

-- INSERT: Guilda
INSERT INTO guilda (nomeGuilda, baseGuilda) VALUES
('SPTechGuild', 'Paulista'),
('Guilda do Novo Mundo', 'Novo Mundo'),
('Guilda das Terras Perdidas', 'Terras Perdidas'),
('Guilda de Kamura', 'Kamura');

-- INSERT: Caçador
INSERT INTO cacador (nomeCacador, hpCacador, generoCacador, fkGuilda) VALUES
('RoyZin', 500, 'Masculino', 1),
('Pocopino', 500, 'Masculino', 1),
('Jorge', 500, 'Masculino', 1),
('Rau', 500, 'Feminino', 1),
('Paula', 500, 'Feminino', 1),
('SixSeveru', 500, 'Masculino', 1),
('Bruninha', 500, 'Feminino', 1),
('Aiden', 500, 'Masculino', 2),
('Comandante', 500, 'Masculino', 2),
('Caçador de Campo', 500, 'Masculino', 2),
('Almirante', 500, 'Masculino', 2),
('Rastreadora', 500, 'Feminino', 2),
('Chefe Meowscular', 500, 'Masculino', 2),
('Fiorayne', 500, 'Feminino', 3),
('Galleus', 500, 'Masculino', 3),
('Arlow', 500, 'Masculino', 3),
('Luchika', 500, 'Feminino', 3),
('Jae', 500, 'Masculino', 3),
('Bahari', 500, 'Masculino', 3),
('Hinoa', 500, 'Feminino', 4),
('Minoto', 500, 'Feminino', 4),
('Utsushi', 500, 'Masculino', 4),
('Fugen', 500, 'Masculino', 4),
('Yomogi', 500, 'Feminino', 4),
('Iori', 500, 'Masculino', 4);


-- INSERT: Amigato
INSERT INTO amigato (nomeAmigato, fkCacador) VALUES
('Muleke', 1),
('ZAZA', 2),
('Potato', 3),
('Espidi Reicer', 4),
('Pitty', 5),
('Ronaldo', 6),
('Vaqueiro', 7),
('Faísca', 8),
('Dango', 9),
('Mochi', 10),
('Lancelot', 11),
('Almirante', 12),
('Chefão', 13),          
('Lancelot', 14),    
('Almirante Jr.', 15),  
('Pólvora', 16),       
('Fúria', 17),         
('Relâmpago', 18),     
('Curioso', 19),        
('Dango', 20),           
('Mochi', 21),          
('Sensei', 22),          
('Shogun', 23),         
('Espetinho', 24),      
('Neko', 25);            


-- INSERT: Armadura
INSERT INTO armadura (nomeArmadura, defesaArmadura) VALUES
('Armadura de Gore Magala', 50),
('Armadura do Malzeno', 120),
('Armadura de Mizutsune', 50),
('Armadura Demolorde', 70),
('Armadura de Rathalos', 65),
('Armadura de Zinogre', 75),
('Armadura de Nergigante', 95),
('Armadura de Brachydios', 85),
('Armadura de Teostra', 110),
('Armadura de Tigrex', 70),
('Armadura de Kushala Daora', 105),
('Armadura de Jagras', 20),
('Armadura de Kulu-Ya-Ku', 25),
('Armadura de Barroth', 40),
('Armadura de Legiana', 60),
('Armadura de Barioth', 70),
('Armadura de Nargacuga', 75),
('Armadura de Glavenus', 80),
('Armadura de Deviljho', 90),
('Armadura de Chameleos', 105),
('Armadura de Velkhana', 115),
('Armadura de Rajang', 125),
('Armadura de Kulve Taroth', 135),
('Armadura de Safi''jiiva', 140),
('Armadura de Alatreon', 145),
('Armadura de Fatalis', 155);

INSERT INTO armaduraCacador (fkArmadura, fkCacador) VALUES
(1, 1), (7, 1), (26, 1),
(2, 2), (15, 2), (21, 2),
(3, 3), (6, 3), (17, 3),
(4, 4), (8, 4), (16, 4),
(5, 5), (18, 5), (22, 5),
(9, 6), (11, 6), (20, 6),
(10, 7), (24, 7), (25, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- INSERT: Arma
INSERT INTO arma (nomeArma, atkArma, tipoArma, elementoArma) VALUES
('Lamina Dinâmo de Gore Magala', 100, 'Cortante', 'Dragão'),
('Glaive Inseto Mizutsune', 144, 'Cortante', 'Água'),
('Espada Longa de Mizutsune', 80, 'Cortante', 'Água'),
('Espada Longa de Deviljho', 120, 'Cortante', 'Dragão'),
('Espadão de Rathalos', 115, 'Cortante', 'Fogo'),
('Lâminas Duplas de Zinogre', 95, 'Cortante', 'Raio'),
('Martelo de Diablos', 135, 'Contusão', 'Nenhum'),
('Berrante de Caça de Teostra', 110, 'Contusão', 'Explosão'),
('Martelo de Brachydios', 130, 'Contusão', 'Explosão'),
('Arco de Legiana', 90, 'Projétil', 'Gelo'),
('Fuzilarco Leve de Nargacuga', 105, 'Projétil', 'Nenhum'),
('Fuzilarco Pesado de Zoh Shia', 160, 'Projétil', 'Dragão'),
('Espada e Escudo de Jagras', 45, 'Cortante', 'Nenhum'),
('Lâmina Cargueira de Barroth', 75, 'Contusão', 'Nenhum'),
('Lança de Barioth', 95, 'Cortante', 'Gelo'),
('Transmachado de Glavenus', 115, 'Cortante', 'Fogo'),
('Lançarma de Rajang', 140, 'Cortante', 'Raio'),
('Espadão de Fatalis', 175, 'Cortante', 'Dragão'),
('Martelo de Jagras', 50, 'Contusão', 'Nenhum'),
('Berrante de Caça de Khezu', 85, 'Contusão', 'Raio'),
('Martelo de Rajang', 145, 'Contusão', 'Raio'),
('Berrante de Caça de Fatalis', 165, 'Contusão', 'Dragão'),
('Arco de Kulu-Ya-Ku', 55, 'Projétil', 'Nenhum'),
('Fuzilarco Leve de Velkhana', 125, 'Projétil', 'Gelo'),
('Arco de Alatreon', 150, 'Projétil', 'Dragão');

INSERT INTO armaCacador (fkArma, fkCacador) VALUES
(1, 1), (18, 1), (16, 1),
(2, 2), (10, 2), (24, 2),
(3, 3), (6, 3), (11, 3),
(4, 4), (9, 4), (15, 4),
(5, 5), (7, 5), (17, 5),
(8, 6), (20, 6), (22, 6),
(12, 7), (25, 7), (21, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

INSERT INTO mapa (nomeMapa, categoriaMapa, climaMapa) VALUES
('Floresta Ancestral', 'Natureza', 'Tropical'),                       
('Templo Esquecido', 'Ruínas', 'Temperado'),                          
('Ermo das Agulhas', 'Natureza', 'Extremo'),                        
('Fronteira Glacial', 'Natureza', 'Extremo'),                       
('Fenda do Ancião', 'Natureza', 'Extremo'),                       
('Posto Avançado Elgado', 'Acampamento', 'Tropical'),                
('Cavernas do El Dorado', 'Subterrâneo', 'Extremo'),                  
('Vale Isolado', 'Arena', 'Extremo'),                                 
('Terra Sagrada', 'Arena', 'Extremo'),                                
('Castelo Schrade', 'Ruínas', 'Nublado'),                              
('Estação Consolação', 'Subterrâneo', 'Controlado'),                   
('Marginal Tietê', 'Urbano', 'Nublado'),                              
('Estação Trianon-Masp', 'Subterrâneo', 'Controlado'),                
('Parque Ibirapuera', 'Natureza', 'Tropical'),                        
('Linha Vermelha', 'Subterrâneo', 'Controlado'), 
('Radial Leste', 'Urbano', 'Temperado');                                            

INSERT INTO missao (nomeMissao, descricaoMissao, urgenciaMissao, duracaoMinutosMissao, recompensaMissao, fkMapa) VALUES
('Ameaça na Trilha', 'Um bando de Jagras está atacando as carroças de suprimentos na entrada da Floresta Ancestral. Espante a matilha para liberar a passagem.', '1 Estrela', 50, 1800, 1),
('Batedores Velozes', 'Um grupo de Velociprey está cercado ao redor do acampamento base no Templo Esquecido. Limpe a área antes que avancem sobre os pesquisadores.', '1 Estrela', 50, 2200, 2),
('Ladrão de Ovos', 'Um Kulu-Ya-Ku está invadindo os ninhos da Floresta Ancestral e usando pedras para afastar os guardas. Recupere os suprimentos e derrote-o.', '2 Estrelas', 50, 3500, 1),
('O Líder da Matilha', 'Um Grande Jagras devorou uma presa gigante e está bloqueando a clareira principal da Floresta Ancestral. Cace o líder do bando.', '2 Estrelas', 50, 4200, 1),
('Fúria na Selva', 'Um Congalala alfa invadiu as áreas de coleta da Floresta Ancestral e está atacando quem se aproxima. Expulse a fera do território.', '3 Estrelas', 50, 5800, 1),
('Couraça de Lama', 'Um Barroth enfurecido bloqueou o oásis central do Ermo das Agulhas. Derrote-o para restaurar o acesso à água da expedição.', '4 Estrelas', 50, 7500, 3),
('Sombra nas Cavernas', 'Uma Legiana foi avistada nas cavernas escuras da Fronteira Glacial. Leve itens de cura e cuidado com suas rajadas de gelo.', '5 Estrelas', 50, 9500, 4),
('Presas de Gelo', 'Um Barioth está dominando os picos nevados da Fronteira Glacial e impedindo o avanço das equipes de reconhecimento. Neutralize a ameaça.', '6 Estrelas', 50, 14500, 4),
('Névoa Enganosa', 'Um Chameleos ficou invisível na Floresta Ancestral e está roubando os itens dos caçadores. Rastreie e derrote o dragão camaleão.', '7 Estrelas', 50, 19500, 1),
('Fúria da Arena Dupla', 'Um Rajang e um Deviljho foram avistados disputando território no Ermo das Agulhas. Sobreviva à fúria dessas duas bestas implacáveis.', '7 Estrelas', 40, 26000, 3),
('Governantes dos Céus e da Terra', 'O casal real Rathalos e Rathian está patrulhando agressivamente a Floresta Ancestral. Caçadores experientes são necessários para abater ambos.', '7 Estrelas', 50, 22000, 1),
('Sinfonia de Fogo e Gelo', 'Um Teostra e uma Velkhana estão colidindo na Fenda do Ancião, alterando drasticamente o clima da região. Derrote os dois Dragões Anciões.', '8 Estrelas', 40, 34000, 5),
('Devorador de Anciões', 'Um Nergigante foi avistado perseguindo outros dragões na Fenda do Ancião. Intercepte-o antes que absorva mais bioenergia.', '8 Estrelas', 40, 31000, 5),
('Nobreza Carmesim', 'O Dragão Ancião Malzeno está drenando a energia vital ao redor do Posto Avançado Elgado. Apenas caçadores de elite estão autorizados.', '8 Estrelas', 35, 36000, 6),
('O Despertar do Casulo', 'Um fluxo anormal de bioenergia culminou no nascimento do misterioso Xeno''jiiva nas profundezas da Fenda do Ancião. Contenha-o antes que absorva toda a região.', '8 Estrelas', 45, 39000, 5),
('Banquete da Deusa Dourada', 'Uma Kulve Taroth coberta por um manto maciço de ouro puro surgiu nas cavernas vulcânicas. Quebre seus chifres antes que ela recue.', '9 Estrelas', 40, 48000, 7),
('Estrela Safira do Abismo', 'A forma adulta e perfeita despertou: Safi''jiiva está drenando a energia vital do terreno para se regenerar. Derrote o imperador vermelho!', '9 Estrelas', 35, 52000, 8),
('Crepúsculo Elemental', 'O temido Dragão Negro Alatreon surgiu alternando entre fogo, gelo e raio sem controle. Apenas caçadores com armas elementais sobreviverão.', '9 Estrelas', 35, 56000, 9),
('A Lenda Negra de Schrade', 'O temido Fatalis retornou às ruínas do Castelo Schrade. Missão crítica para a sobrevivência da Guilda contra a calamidade máxima.', '9 Estrelas', 30, 65000, 10),
('Invasão Inesperada!', 'Um Blagonga chegou na estação da Consolação e está destruindo tudo! Ele deve ser caçado, se não o horário de pico vai ser bem pior...', '9 Estrelas', 30, 30000, 11),
('Trânsito Congelado', 'Um Barioth pousou bem no meio da Marginal Tietê e congelou as três faixas! Tire ele de lá antes que o aplicativo de trânsito trave de vez.', '7 Estrelas', 50, 18000, 12),
('Apagão na Paulista', 'Um Khezu grudou no teto da estação Trianon-Masp e está sugando toda a energia da avenida. Cace ele antes que acabe a bateria do pessoal!', '5 Estrelas', 50, 9500, 13),
('Pique-Esconde no Parque', 'Um Chameleos ficou invisível no meio do Parque Ibirapuera e está roubando os lanches da galera. Ache e derrote o engraçadinho!', '7 Estrelas', 50, 19500, 14),
('Caos na Linha Vermelha', 'Um Rajang e um Deviljho começaram a quebrar tudo entre Itaquera e Guaianases! Se não pararem os dois agora, ninguém volta pra casa hoje.', '9 Estrelas', 40, 35000, 15),
('Choque Térmico na Zona Leste', 'Um Teostra e uma Velkhana se encontraram no meio da Radial Leste e o clima ficou maluco entre fogo e gelo. Contenha os dois dragões!', '9 Estrelas', 35, 42000, 16);

INSERT INTO monstro (nomeMonstro, especieMonstro, elementoMonstro, hpMonstro, atkMonstro, descricaoMonstro) VALUES
('Jagras', 'Serpe de Presas', 'Nenhum', 450, 35, 'Pequeno predador que caça em bandos organizados nas florestas.'),                
('Velociprey', 'Serpe Pássaro', 'Nenhum', 500, 40, 'Predador ágil de escamas azuis que ataca em grupo com saltos rápidos.'),      
('Kulu-Ya-Ku', 'Serpe Pássaro', 'Nenhum', 1800, 75, 'Serpe bípede conhecida por roubar ovos e usar pedras como escudo.'),             
('Grande Jagras', 'Serpe de Presas', 'Nenhum', 2400, 90, 'Líder glutão dos bandos de Jagras capaz de engolir presas inteiras.'),        
('Congalala', 'Besta de Presas', 'Nenhum', 3100, 110, 'Besta rosada territorial com apetite insaciável e ataques fétidos.'),       
('Barroth', 'Serpe Bruta', 'Água', 3600, 125, 'Serpe blindada que se cobre de lama endurecida e investe com a cabeça.'),            
('Legiana', 'Serpe Voadora', 'Gelo', 4100, 135, 'Predador elegante que congela suas presas com rajadas de vento gélido.'),         
('Barioth', 'Serpe Voadora', 'Gelo', 4600, 150, 'Serpe dente-de-sabre extremamente veloz sobre superfícies congeladas.'),             
('Chameleos', 'Dragão Ancião', 'Veneno', 6800, 185, 'Dragão Ancião capaz de ficar invisível e liberar névoas tóxicas.'),              
('Rajang', 'Besta de Presas', 'Raio', 6200, 220, 'Besta ultra-agressiva que canaliza energia elétrica e ganha pelos dourados.'),      
('Deviljho', 'Serpe Bruta', 'Dragão', 6400, 205, 'Predador nômade insaciável cuja fúria libera sopros de energia dracônica.'),        
('Rathalos', 'Serpe Voadora', 'Fogo', 4500, 145, 'O Rei dos Céus, famoso por patrulhar territórios e cuspir bolas de fogo.'),        
('Rathian', 'Serpe Voadora', 'Fogo', 4400, 140, 'A Rainha da Terra, conhecida por seus ataques terrestres e cauda venenosa.'),         
('Teostra', 'Dragão Ancião', 'Fogo', 7200, 210, 'Imperador das chamas envolto em pó explosivo e calor escaldante.'),                  
('Velkhana', 'Dragão Ancião', 'Gelo', 7100, 205, 'Dragão Ancião majestoso que congela o ar e ergue muralhas de gelo.'),                
('Nergigante', 'Dragão Ancião', 'Nenhum', 7500, 225, 'Devorador de Anciões que regenera espinhos negros endurecidos em combate.'),     
('Malzeno', 'Dragão Ancião', 'Dragão', 8200, 240, 'Dragão nobre e veloz que drena a energia vital das presas com parasitas.'),         
('Xeno''jiiva', 'Dragão Ancião', 'Dragão', 9000, 250, 'Ser recém-desperto de um casulo que concentra pura bioenergia.'),               
('Kulve Taroth', 'Dragão Ancião', 'Fogo', 15000, 265, 'Dragão colossal revestido por um manto brilhante de ouro derretido.'),         
('Safi''jiiva', 'Dragão Ancião', 'Dragão', 20000, 285, 'Forma adulta perfeita que absorve energia do solo para se regenerar.'),      
('Alatreon', 'Dragão Ancião', 'Dragão', 11500, 300, 'Dragão Negro instável capaz de dominar fogo, gelo, raio e dragão.'),             
('Fatalis', 'Dragão Ancião', 'Fogo', 12000, 330, 'Dragão lendário que reduziu o Reino de Schrade a cinzas em uma única noite.'),      
('Blagonga', 'Besta de Presas', 'Gelo', 4900, 165, 'Líder agressivo das montanhas nevadas que arremessa blocos de gelo.'),          
('Khezu', 'Serpe Voadora', 'Raio', 3800, 130, 'Serpe cega de cavernas que dispara descargas elétricas pelo corpo.');                


INSERT INTO monstrosMissao (fkMonstro, fkMissao) VALUES
-- Missões com um monstro 
(1, 1),   
(2, 2),   
(3, 3),  
(4, 4),  
(5, 5),   
(6, 6),  
(7, 7),   
(8, 8),   
(9, 9),   
(16, 13),
(17, 14),
(18, 15),
(19, 16),
(20, 17),
(21, 18),
(22, 19),
(23, 20),
(8, 21),
(24, 22),
(9, 23),  

-- Missoes com mais de um monstro
(10, 10),
(11, 10),
(12, 11),
(13, 11),
(14, 12),
(15, 12),
(10, 24),
(11, 24),
(14, 25),
(15, 25);

INSERT INTO grupoMissao (fkCacador, fkMissao) VALUES
(8, 1),                   
(20, 2),                  
(9, 3), (12, 3),            
(14, 4), (17, 4),         

(21, 5), (24, 5),         
(10, 6), (11, 6),           
(15, 7), (18, 7), (19, 7), 
(22, 8), (23, 8), (25, 8),   
(8, 9), (9, 9), (12, 9), (13, 9),      
(10, 10), (11, 10), (14, 10), (15, 10), 
(20, 11), (21, 11), (22, 11), (23, 11),  

(1, 12), (2, 12), (8, 12), (14, 12),   
(3, 13), (4, 13), (11, 13), (13, 13),  
(5, 14), (6, 14), (14, 14), (17, 14),  
(1, 15), (7, 15), (8, 15), (10, 15),    

(1, 16), (2, 16), (3, 16), (4, 16), (5, 16), (6, 16), (7, 16),
(8, 16), (9, 16), (10, 16), (11, 16), (12, 16), (13, 16), (14, 16),
(15, 16), (16, 16), (17, 16), (18, 16), (19, 16), (20, 16),

(1, 17), (2, 17), (3, 17), (4, 17), (5, 17), (6, 17), (7, 17),
(8, 17), (9, 17), (10, 17), (11, 17), (12, 17), (13, 17), (14, 17),
(15, 17), (16, 17), (17, 17), (21, 17), (22, 17), (23, 17),

(2, 18), (4, 18), (6, 18), (8, 18),      
(1, 19), (3, 19), (5, 19), (7, 19),      

(1, 20), (2, 20), (3, 20), (4, 20),  
(2, 21), (5, 21), (6, 21), (7, 21), 
(1, 22), (3, 22), (5, 22),             
(4, 23), (6, 23), (7, 23), (24, 23), 
(1, 24), (2, 24), (6, 24), (7, 24),  
(3, 25), (4, 25), (5, 25), (8, 25);   

-- SELECTs Fáceis

-- Traga o nome de todas as armas que sejam do tipo Cortante, ordene pelo ataque da arma.
SELECT nomeArma FROM arma
WHERE tipoArma = 'Cortante'
ORDER BY atkArma;

-- Traga o nome e o elemento da arma que tenha "gore" em seu nome.
SELECT nomeArma, elementoArma FROM arma
WHERE nomeArma LIKE '%gore%';

-- Traga o nome e o ataque das armas que tenham "Espada" em seu nome, e um ataque maior do que 100.
SELECT nomeArma, atkArma FROM arma
WHERE nomeArma LIKE 'Espada%' AND atkArma > 100;

-- Traga todas as informações das armas que tenham "Fatalis" em seu nome, ordene pelo ataque do maior para o menor.
SELECT * FROM arma
WHERE nomeArma LIKE '%fatalis%'
ORDER BY atkArma DESC;

-- Traga todas as missões que se deve caçar um "Deviljho"
SELECT *
FROM missao
WHERE descricaoMissao LIKE '%Deviljho%';

-- Traga todas as missões de 9 estrelas que durem menos de 40 minutos
SELECT * FROM missao
WHERE duracaoMinutosMissao < 40 AND
urgenciaMissao = '9 Estrelas';

-- Traga todas as missões que paguem mais de 18000 de recompensa
SELECT * FROM missao
WHERE recompensaMissao > 18000;

-- Retorne o nome dos mapas ordenados pelo clima em ordem decrescente.
SELECT nomeMapa FROM mapa ORDER BY climaMapa DESC;

-- Retorne o nome e a categoria dos mapas onde o clima é extremo ou controlado.
SELECT nomeMapa, categoriaMapa FROM mapa WHERE climaMapa IN ('Extremo', 'Controlado');

-- Liste o nome e a defesa das armaduras com defesa de 120 ou mais, ordenado pela defesa da armadura da maior para a menor
SELECT nomeArmadura, defesaArmadura
FROM armadura
WHERE defesaArmadura >= 120
ORDER BY defesaArmadura DESC;

-- Liste o nome e a defesa das armaduras que contenham a letra "k" em algum lugar, da menor defesa para a maior.
SELECT nomeArmadura, defesaArmadura
FROM armadura
WHERE nomeArmadura LIKE '%k%'
ORDER BY defesaArmadura ASC;

-- Liste o nome e o gênero das caçadoras do gênero Feminino cujo nome termina com "a", em ordem alfabética.
SELECT nomeCacador, generoCacador
FROM cacador
WHERE generoCacador = 'Feminino'
  AND nomeCacador LIKE '%a'
ORDER BY nomeCacador ASC;

-- Liste o nome e o HP dessesdos caçadores de genero masculino que tenham fkGuilda = 3, em ordem alfabética decrescente.
SELECT nomeCacador, hpCacador
FROM cacador
WHERE fkGuilda = 3
  AND generoCacador = 'Masculino'
ORDER BY nomeCacador DESC;

-- Liste o nome, o ataque e a descrição dos monstros cuja descrição contém a palavra "gelo", do menor ataque para o maior.
SELECT nomeMonstro, atkMonstro, descricaoMonstro
FROM monstro
WHERE descricaoMonstro LIKE '%gelo%'
ORDER BY atkMonstro ASC;

-- Liste o nome, a espécie e o ataque dos monstros que não são da espécie "Dragão Ancião" e têm ataque igual ou maior que 140, ordenando pelo ataque do maior ao menor
SELECT nomeMonstro, especieMonstro, atkMonstro
FROM monstro
WHERE especieMonstro <> 'Dragão Ancião'
  AND atkMonstro >= 140
ORDER BY atkMonstro DESC;

-- SELECTs Médios

-- Traga a contagem de quantas armas o caçador "Pocopino" tem.
SELECT COUNT(idArma) FROM arma
JOIN armaCacador ON fkArma = idArma
JOIN cacador ON fkCacador = idCacador
WHERE nomeCacador = 'Pocopino';

-- Um acidente em campo ocorreu, o caçador "Royzin" tentou criar um golpe novo e sua propria arma o atingiu, Traga a quantidade de vida que ele tinha com saude cheia e tambem a quantidade de vida que ele ficou depois do acidente, Use Concat para trazer os dados em uma só mensagem.
SELECT CONCAT('Vida antes do ataque ',hpCacador, ' Vida depois do ataque acidental ' ,(hpCacador - atkArma)) AS Acidente_em_campo FROM arma
JOIN armaCacador ON fkArma = idArma
JOIN cacador ON fkCacador = idCacador
WHERE nomeCacador = 'Royzin';

-- O caçador "Pocopino" é especialista em armas do elemento Água, traga o nome de todas as armas, seu elemento, o nome do dono dessa arma e além disso um campo que diz se o caçador é especialista ou não com aquela arma.
SELECT 
nomeArma,
nomeCacador,
elementoArma,
CASE
	WHEN elementoArma = 'Água' THEN 'especialista'
    ELSE 'não especialista'
END AS 'especialidade'
FROM arma
JOIN armaCacador ON fkArma = idArma
JOIN cacador ON fkCacador = idCacador
WHERE nomeCacador = 'Pocopino';

-- O caçador "SixSeveru" é especialista em armas do elemento Raio, traga o nome de todas as armas, seu elemento, o nome do dono dessa arma e além disso um campo que diz se o caçador é especialista ou não com aquela arma.
SELECT 
nomeArma,
nomeCacador,
elementoArma,
CASE
	WHEN elementoArma = 'Raio' THEN 'especialista'
    ELSE 'não especialista'
END AS 'especialidade'
FROM arma
JOIN armaCacador ON fkArma = idArma
JOIN cacador ON fkCacador = idCacador
WHERE nomeCacador = 'SixSeveru';

-- Traga a media de dano de todas as armas que são do elemento Dragão e pertencem ao caçador "Rau"
SELECT AVG(atkArma) FROM arma
JOIN armaCacador ON fkArma = idArma
JOIN cacador ON fkCacador = idCacador
WHERE elementoArma = 'Dragão' AND nomeCacador = 'Rau';

-- Traga as missões, a localidade, e seus valores de recompensa, classificados como
-- Recompensa de Mestre, quando acima de 20 mil, Recompensa Experiente, quando abaixo de 20 mil e acima de 10 mil, e Recompensa de Iniciante, quando abaixo de 10 mil,
-- ordenando da mais cara para a mais barata
SELECT nomeMissao,
nomeMapa,
CASE
           WHEN recompensaMissao > 20000 THEN 'Recompensa de Mestre'
           WHEN recompensaMissao BETWEEN 10000 AND 20000 THEN 'Recompensa Experiente'
           WHEN recompensaMissao < 10000 THEN 'Recompensa Iniciante'
END AS Recompensas
FROM missao
JOIN mapa
ON missao.fkMapa = mapa.idMapa
ORDER BY recompensaMissao DESC;

-- Traga o nome dos monstros acompanhando o nome da missão dele
SELECT nomeMonstro AS 'Nome criatura', nomeMissao AS 'Nome expedição' FROM monstro
	JOIN monstrosMissao ON monstro.idMonstro = monstrosMissao.fkMonstro
    JOIN missao ON missao.idMissao = monstrosMissao.fkMissao;

-- Traga a contagem de quantas missões se passam em mapa de clima extremo.
SELECT COUNT(*) AS quantidade_missoes_clima_extremo
FROM missao
JOIN mapa ON missao.fkMapa = mapa.idMapa
WHERE mapa.climaMapa = 'Extremo';

-- Precisamos saber quais são as fraquezas e tipagem elemental dos monstros, traga esses dados usando CASE e quando o monstro tiver o tipo como 'nenhum' marque como 'tipo indefinido' (Use alias para melhorar a visualização do usuário) (Tipos = Água, Gelo, Veneno, Raio, Dragão, Fogo, Nenhum / Respectivas fraquezas: Raio, Fogo, Indefinido, Gelo, Dragão, Água, Indefinido)
SELECT nomeMonstro AS 'Nome criatura', elementoMonstro AS 'Elemento',
	CASE 
		WHEN elementoMonstro = 'Água' THEN 'Raio'
        WHEN elementoMonstro = 'Gelo' THEN 'Fogo'
        WHEN elementoMonstro = 'Veneno' THEN 'Indefinido (Veneno)'
        WHEN elementoMonstro = 'Raio' THEN 'Gelo'
        WHEN elementoMonstro = 'Dragão' THEN 'Dragão'
        WHEN elementoMonstro = 'Fogo' THEN 'Água'
        ELSE 'Indefinido'
	END AS 'Fraqueza criatura'
FROM monstro;

-- Traga as missões com a maior quantidade de estrelas na urgência e o nome dos monstros dela (Utilize alias para melhor visualização)
SELECT
    m.nomeMonstro AS 'Nome criatura',
    mi.urgenciaMissao AS 'Urgencia da missao (mais alto)'
FROM monstro m
JOIN monstrosMissao mm ON m.idMonstro = mm.fkMonstro
JOIN missao mi ON mi.idMissao = mm.fkMissao
WHERE mi.urgenciaMissao = (
    SELECT MAX(urgenciaMissao)
    FROM missao
);

-- SELECTs Difíceis

-- Traga o nome do caçador, o nome da arma, o nome do monstro, nome da missao e sua urgencia da missao "Pique-Esconde no Parque"
SELECT 
nomeCacador, 
nomeArma, 
nomeMonstro, 
nomeMissao,
urgenciaMissao
FROM cacador
JOIN grupoMissao ON fkCacador = idCacador
JOIN missao ON fkMissao = idMissao
JOIN monstrosMissao AS MM ON MM.fkMissao = idMissao
JOIN monstro ON fkMonstro = idMonstro
JOIN armaCacador AS AM ON AM.fkCacador = idCacador
JOIN arma ON fkArma = idArma
WHERE nomeMissao = 'Pique-Esconde no parque'
GROUP BY nomeCacador, nomeMonstro, nomeMissao, nomeArma, urgenciaMissao;

-- Mostre o nome, arma e amigato de todos os caçadores que tem missões na linha vermelha
SELECT 
    c.nomeCacador AS 'Caçador',
    a.nomeArma AS 'Arma',
    am.nomeAmigato AS 'Amigato'
FROM cacador AS c
JOIN amigato AS am 
    ON am.fkCacador = c.idCacador
JOIN armaCacador AS ac 
    ON ac.fkCacador = c.idCacador
JOIN arma AS a 
    ON a.idArma = ac.fkArma
JOIN grupoMissao AS gm 
    ON gm.fkCacador = c.idCacador
JOIN missao AS m 
    ON m.idMissao = gm.fkMissao
JOIN mapa AS mp 
    ON mp.idMapa = m.fkMapa
WHERE mp.nomeMapa = 'Linha Vermelha';

-- Mostre o nome da missão, a urgência, a recompensa, quantas de guildas distintas que participaram, quantos caçadores participaram e quantos desses eram da SPTechGuild.
-- Ordene pela quantidade de membros da SPTechGuild decrescente.
SELECT mi.nomeMissao,
       mi.urgenciaMissao,
       COUNT(DISTINCT c.fkGuilda) AS qtdGuildas,
       COUNT(gm.fkCacador) AS qtdCacadores,
       SUM(CASE WHEN g.nomeGuilda = 'SPTechGuild' THEN 1 ELSE 0 END) AS cacadoresSPTech
FROM missao AS mi
JOIN grupoMissao AS gm ON gm.fkMissao = mi.idMissao
JOIN cacador AS c ON c.idCacador = gm.fkCacador
JOIN guilda AS g ON g.idGuilda = c.fkGuilda
GROUP BY mi.idMissao, mi.nomeMissao, mi.urgenciaMissao, mi.recompensaMissao
ORDER BY cacadoresSPTech DESC;

-- Para cada espécie de monstro, traga a soma de HP, a soma de ATK, e a quantidade de monstros pertencentes a aquela espécie. Ordene pela quantidade de monstros decrescente.
SELECT m.especieMonstro, SUM(m.hpMonstro) AS somaHp, SUM(atkMonstro) AS somaAtk, COUNT(*) AS qntMonstros FROM monstro AS m
GROUP BY m.especieMonstro
ORDER BY qntMonstros DESC;

-- Os caçadores responsáveis pela missão "Invasão Inesperada!" combinaram um ataque surpresa contra o monstro Blagonga pelo bem do transporte público!
-- Traga o nome de cada caçador da missão, a soma do ataque de todas as suas armas, e a porcentagem de HP que este ataque irá tirar do blagonga. Use CONCAT e ROUND para colocar a porcentagem e arrendondar em duas casas
SELECT c.nomeCacador, SUM(a.atkArma) AS somaAtk, CONCAT(ROUND(SUM(a.atkArma) / monst.hpMonstro * 100, 2), '%') AS porcentagemHp
FROM cacador AS c
JOIN armaCacador AS ac ON ac.fkCacador = c.idCacador
JOIN arma AS a ON a.idArma = ac.fkArma
JOIN grupoMissao AS gm ON c.idCacador = gm.fkCacador
JOIN missao AS m ON m.idMissao = gm.fkMissao
JOIN monstrosMissao AS mm ON mm.fkMissao = m.idMissao
JOIN monstro AS monst ON mm.fkMonstro = monst.idMonstro
WHERE m.nomeMissao = 'Invasão Inesperada!'
GROUP BY c.idCacador, c.nomeCacador, monst.hpMonstro;

-- SELECTs Challenge

-- O Dragão Negro Alatreon surgiu durante a missão "Crepúsculo Elemental" e começou a carregar seu ataque mais temido: o Julgamento Escaton. A única forma de resistir é causar muito dano elemental antes da explosão.
-- Faça um SELECT que traga, para cada caçador que participou da missão "Crepúsculo Elemental":
-- o nome do caçador e sua guilda;
-- a quantidade de armas elementais que ele possui (ignore armas de elemento "Nenhum");
-- a soma do ataque dessas armas;
-- uma coluna de status: se a soma do ataque for igual ou maior que 350, mostre "Resistiu ao Julgamento"; caso contrário, "Derrotado".
-- Ordene pela soma do ataque, da maior para a menor.
SELECT c.nomeCacador, g.nomeGuilda, COUNT(ac.fkArma) AS qntArmasElementais, SUM(a.atkArma) AS somaAtkElemental, CASE
           WHEN SUM(a.atkArma) >= 350 THEN 'Resistiu ao Julgamento'
           ELSE 'Derrotado'
       END AS 'status'
FROM cacador AS c
JOIN guilda AS g ON g.idGuilda = c.fkGuilda
JOIN grupoMissao AS gm ON gm.fkCacador = c.idCacador
JOIN missao AS mi ON mi.idMissao = gm.fkMissao
JOIN armaCacador AS ac ON ac.fkCacador = c.idCacador
JOIN arma AS a ON a.idArma = ac.fkArma
WHERE a.elementoArma <> 'Nenhum'
  AND mi.nomeMissao = 'Crepúsculo Elemental'
GROUP BY c.idCacador, c.nomeCacador, g.nomeGuilda
ORDER BY somaAtkElemental DESC;

-- Os pesquisadores da Guilda querem saber quais monstros de grande porte mais deram trabalho aos caçadores.
-- Mostre o nome do monstro, sua espécie, seu HP, em quantas missões diferentes ele apareceu e quantos caçadores diferentes já o enfrentaram.
-- Liste apenas os monstros cujo HP seja maior que a média de HP de todos os monstros.
-- Ordene pela quantidade de caçadores, do maior para o menor.
SELECT m.nomeMonstro, m.especieMonstro, m.hpMonstro, COUNT(DISTINCT mm.fkMissao) AS qntMissoesDiferentes, COUNT(DISTINCT gm.fkCacador) AS qntCacadoresDistintos
FROM monstro AS m 
JOIN monstrosMissao AS mm ON mm.fkMonstro = m.idMonstro
JOIN missao AS mi ON mi.idMissao = mm.fkMissao
JOIN grupoMissao AS gm ON gm.fkMissao = mi.idMissao
WHERE m.hpMonstro > (SELECT AVG(hpMonstro) FROM monstro)
GROUP BY m.idMonstro, m.nomeMonstro, m.especieMonstro, m.hpMonstro
ORDER BY qntCacadoresDistintos DESC;
