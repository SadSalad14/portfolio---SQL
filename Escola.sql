

create database Escola;

use Escola;

create table Turma
(Codtur int not null primary key,
Nomtur varchar(20),
Codser int not null,
Codgrau int not null);

alter table Turma
add foreign key (Codser) references Série(Codser),
add foreign key (Codgrau) references Grau(Codgrau);

create table Materia
(CodMat int not null primary key,
DescMat varchar(20) not null);

create table Boletin
(CodAlu int not null,
CodSer int not null,
CodGrau int not null,
CodMat int not null,
Nota1 real,
Nota2 real,
Nota3 real,
primary key (CodAlu, CodSer, CodGrau, CodMat));

alter table Boletin
add foreign key (CodAlu) references Aluno(Codalu),
add foreign key (CodSer) references  Série(Codser),
add foreign key (CodGrau) references Grau(Codgrau),
add foreign key (CodMat) references Materia(CodMat);

create table Curriculo
(Codser int not null,
Codgrau int not null,
codmat int not null,
Carga int);

alter table Curriculo
rename column codmat to Codmat;

alter table Curriculo
add primary key (Codser, Codgrau, Codmat);

alter table Curriculo
add foreign key (Codser) references Série(Codser),
add foreign key (Codgrau) references Grau(Codgrau),
add foreign key (Codmat) references Materia(CodMat);

create table Aluno
(Codalu int not null primary key,
Nome varchar(50) not null,
Enderço varchar(100) not null,
Cep int,
Bairro varchar(20),
Cidade varchar(20),
DatNasc datetime,
CodTur int);

alter table Aluno
add foreign key (CodTur) references Turma(Codtur);

create table Série
(Codser int not null primary key,
DescSer varchar(20) not null);

create table Grau
(Codgrau int not null primary key,
DescGrau varchar(20) not null);