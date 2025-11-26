create database AtividadeAva;
use AtividadeAva;
create table hospedes(
codHosp int not null auto_increment unique,
nome varchar(45),
cpf varchar(45) unique not null,
tel int  ,
endereco varchar(45),

constraint pkcodHosp primary key(codHosp));

select*from servicos;




create table quartos(
codQuarto int not null auto_increment unique,
tipoQuarto varchar(45) unique,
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
codHosp int not null auto_increment unique,
codQuarto int not null auto_increment unique,


constraint pkcodReservas primary key(codReservas),
constraint fkcodHosp foreign key 




DROP TABLE servicos;



show tables;