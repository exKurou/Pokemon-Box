CREATE TABLE IF NOT EXISTS Movimentos (
    id_Movimentos INT AUTO_INCREMENT PRIMARY KEY,

    nome_Movimentos VARCHAR(50) NOT NULL, -- todo movimento possui um nome
    categoria_Movimentos ENUM('Physical', 'Special', 'Status') NOT NULL, -- os movimentos possuem 3 categorias: Physical, Special, Status; Physical são os que realizam contato físico com o alvo, Special não realiza contato físico com o alvo e Status não causam dano diretamente, mas alteram as condições do combate
    acuracia_Movimentos TINYINT, -- chance de acerto base do movimento
    power_point_Movimentos TINYINT NOT NULL, -- quantidade de vezes que o movimento pode ser usado
    power_Movimentos TINYINT, -- dano base do movimento, NULL no caso dos Status
    efeito_Movimentos TEXT, -- o que ele faz além de causar dano, se causar dano
    Tipagem_id_Tipagem INT, -- todo movimento possui uma tipagem

    FOREIGN KEY (Tipagem_id_Tipagem) REFERENCES Tipagem(id_Tipagem)
);