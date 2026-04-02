create database Cantina;
use Cantina;

create table Cliente
(Cod_Cli int not null primary key,
Nom_Cli varchar(30) not null,
Saldo_Cli decimal(10,2),
Lim_Cli decimal(10,2),
Cod_pat int not null,
Cod_lot int);

alter table Cliente
add foreign key (Cod_pat) references Patente(Cod_Pat);

alter table Cliente
add foreign key (Cod_lot) references Lotacao(Cod_Lot);

create table Lotacao
(Cod_Lot int not null primary key,
Nom_Lot varchar(30) not null,
Sigla_Lot char(3));

create table Patente
(Cod_Pat int not null primary key,
Nom_Pat varchar(30) not null,
Sigla_Pat char(3) not null);

create table Tipo_prod
(Cod_Tipo int not null primary key,
Desc_Tipo varchar(30) not null);

create table Fornecedor
(Cod_For int not null primary key,
Nome_For varchar(30) not null,
Cont_For varchar(40));

create table Produtos
(Cod_Pro int not null primary key,
Desc_Pro varchar(30) not null,
Cod_tipo int not null,
Cod_For int not null,
Qnd_Prod int not null,
Uni_Pod char(3) not null,
Niv_Rep int);

alter table Produtos
add foreign key (Cod_tipo) references Tipo_prod(Cod_Tipo),
add foreign key (Cod_For) references Fornecedor(Cod_For);

create table Vendas
(Seq_Venda int not null primary key,
Data_vend date not null,
Val_tot decimal(10,2) not null,
Val_Pago decimal(10,2) not null,
Qnd_Itens int not null,
Cod_Cli int not null,
Form_Pag int not null);

alter table Vendas
add foreign key (Cod_Cli) references Cliente(Cod_Cli);

create table Itens
(Seq_Ven int not null,
Cod_pro int not null,
Val_Item decimal(10,2) not null,
Qnd_Item int not null,
primary key (Cod_pro, Seq_Ven));

alter table Itens
add foreign key (Cod_pro) references Produtos(Cod_Pro);

alter table Itens
add foreign key (Seq_Ven) references Vendas(Seq_Venda);

create table Pagamentos
(Seq_Pgm int not null primary key,
Cod_Cli int not null,
Data_Pgm date not null,
Val_Pgm decimal(10,2) not null);

alter table Pagamentos
add foreign key (Cod_Cli) references Cliente(Cod_Cli);

create table Caixa
(Data_Caixa date not null primary key,
Data_Abert date not null,
Hora_abert date not null,
Val_Ini_Din decimal(10,2) not null,
Val_Fin_Din decimal(10,2) not null,
Val_Tot_Ven decimal(10,2) not null);