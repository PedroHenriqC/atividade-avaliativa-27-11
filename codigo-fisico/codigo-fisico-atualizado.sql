create database AtividadeAva;
use AtividadeAva;
create table hospedes(
codHosp int not null auto_increment unique,
nome varchar(45),
cpf varchar(45) unique not null,
tel varchar(45)  ,
endereco varchar(45),

constraint pkcodHosp primary key(codHosp));





create table quartos(
codQuarto int not null auto_increment unique,
tipoQuarto varchar(45),
precoDiaria float(25),
statusAtual varchar(45),

constraint pkcodQuarto primary key(codQuarto));

create table servicos(
codServicos int not null auto_increment unique,
nome varchar(45),
precoUnitario float (25),
servicosEx varchar(45),

constraint pkcodServicos primary key(codServicos));










create table reservas(
codReservas int not null auto_increment unique,
dataCheckIn date,
dataCheckOut date,
valorTotal float(25),
codHosp int not null,
codQuarto int not null,



constraint pkcodReservas primary key (codReservas),
constraint fkcodHosp foreign key (codHosp) references hospedes (codHosp),
constraint fkcodQuarto foreign key (codQuarto) references quartos (codQuarto));

create table consumoServico (
codConsumoServi int not null auto_increment unique,
codHosp int not null,
codReservas int not null,
codServicos int not null,

constraint pkcodConsumoServi primary key (codConsumoServi),
constraint fkcodHosp2 foreign key (codHosp) references hospedes (codHosp),
constraint fkcodReservas foreign key (codReservas) references reservas (codReservas),
constraint fkcodServicos foreign key (codServicos) references servicos (codServicos));

insert into  hospedes (codHosp, nome, cpf, tel, endereco) values (1, 'Bill Gates','111.215.195-11','32-99874-4598', 'Rua de cima');
insert into  hospedes (codHosp, nome, cpf, tel, endereco) values (2, 'Lady Gaga','111.111.111-11', '32-99373-5646', 'Rua de baixo');
insert into  hospedes (codHosp, nome, cpf, tel, endereco) values (3, 'Luke Skywalker','431.541.761-11', '32-99753-5996', 'Rua da esquerda');
insert into  hospedes (codHosp, nome, cpf, tel, endereco) values (4, 'Anakin Skywalker','761.981.653-70', '32-96563-5646', 'Rua de baixo');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (5, 'Arthur Carvalho', '123.456.789-01', '11-98765-4321', 'Rua Monte Verde, 215');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (6, 'Beatriz Figueiredo', '234.567.890-12', '21-99812-4400', 'Av. das Américas, 890');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (7, 'Caio Almeida', '345.678.901-23', '31-98455-2311', 'Rua Jardim Europa, 32');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (8, 'Daniela Nogueira', '456.789.012-34', '41-99520-8899', 'Rua São Bento, 1200');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (9, 'Eduardo Paiva', '567.890.123-45', '51-99110-3308', 'Travessa das Orquídeas, 44');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (10, 'Fernanda Ribeiro', '678.901.234-56', '71-98801-7722', 'Alameda Boa Vista, 75');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (11, 'Gustavo Tavares', '789.012.345-67', '62-99890-1200', 'Rua Central, 520');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (12, 'Helena Duarte', '890.123.456-78', '85-99234-5566', 'Rua Lago Azul, 18');
insert into hospedes (codHosp, nome, cpf, tel, endereco)  values (13, 'Igor Matos', '901.234.567-89', '48-99912-7800', 'Av. Beira Mar, 905');




insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (1, 'quarto luxo', 750, 'disponível');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (2, 'quarto standard', 450, 'ocupado');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (3, 'suíte master', 1200, 'reservado');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (4, 'quarto família', 600, 'em limpeza');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (5, 'suíte master', 780, 'disponível');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (6, 'quarto standard', 430, 'em manutenção');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (7, 'suíte master', 1150, 'ocupado');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (8, 'quarto família', 620, 'disponível');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (9, 'quarto luxo', 790, 'reservado');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (10, 'quarto standard', 440, 'ocupado');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (11, 'suíte master', 1300, 'disponível');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (12, 'quarto família', 580, 'em limpeza');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (13, 'quarto luxo', 800, 'em manutenção');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (14, 'quarto standard', 460, 'disponível');
insert into quartos (codQuarto, tipoQuarto, precoDiaria, statusAtual) values (15, 'suíte master', 1250, 'ocupado');



insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (1, 'café da manhã no quarto', 25, 'entrega de refeições no quarto');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (2, 'estacionamento', 40, 'uso de vaga coberta');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (3, 'valet', 55, 'manobrista para estacionar o carro');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (4, 'spa relax', 120, 'massagem relaxante e sauna');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (5, 'massagem premium', 180, 'sessão completa de 60 minutos');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (6, 'internet premium', 20, 'conexão de alta velocidade');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (7, 'transfer aeroporto', 90, 'transporte até aeroporto');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (8, 'transfer eventos', 70, 'transporte para eventos e locais turísticos');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (9, 'acesso área de lazer', 35, 'quadras, cinema e sala de jogos');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (10, 'aluguel de bicicleta', 25, 'bicicleta por hora');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (11, 'limpeza extra', 30, 'limpeza fora do horário padrão');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (12, 'troca extra de toalhas', 15, 'toalhas adicionais');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (13, 'frigobar', 10, 'itens consumidos do frigobar');
insert into servicos (codServicos, nome, precoUnitario, servicosEX) values (14, 'guarda-volumes', 12, 'armazenamento seguro de bagagens');




insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (1, '2025/10/15', '2025/10/20', 2200, 9, 15);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (2, '2025/11/02', '2025/11/06', 1800, 3, 7);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (3, '2025/09/10', '2025/09/12', 750, 12, 4);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (4, '2025/12/21', '2025/12/27', 3500, 1, 10);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (5, '2025/08/03', '2025/08/05', 1200, 7, 2);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (6, '2025/07/14', '2025/07/17', 1600, 5, 13);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (7, '2025/06/01', '2025/06/03', 680, 11, 1);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (8, '2025/05/10', '2025/05/14', 2100, 2, 9);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (9, '2025/04/22', '2025/04/26', 1500, 13, 6);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (10, '2025/03/05', '2025/03/10', 1750, 4, 3);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (11, '2025/02/01', '2025/02/04', 990, 10, 14);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (12, '2025/01/11', '2025/01/15', 1950, 6, 5);
insert into reservas (codReservas, dataCheckIn, dataCheckOut, valorTotal, codHosp, codQuarto) values (13, '2025/09/18', '2025/09/24', 2800, 8, 11);



insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (1, 5, 3, 8);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (2, 12, 7, 2);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (3, 1, 10, 11);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (4, 8, 2, 5);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (5, 3, 9, 1);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (6, 10, 6, 14);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (7, 6, 11, 7);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (8, 2, 1, 9);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (9, 9, 4, 12);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (10, 11, 5, 4);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (11, 7, 8, 10);
insert into consumoservico (codConsumoServi, codHosp, codReservas, codServicos) values (12, 13, 12, 3);



select*from consumoservico ;

show tables;

