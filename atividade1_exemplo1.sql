drop database cd_gb;

create database cd_gb;

use cd_gb;

create table cd(
id_cd int auto_increment primary key,
Titula varchar(50),
id_musica int 
);

create table musicas(
id_musica int auto_increment primary key,
nome varchar(50),
Compositor int,
cantor int,
duracao varchar(5)
);

create table compositor(
id_compositor int auto_increment,
nome varchar(50),
constraint compositor primary key (id_compositor)
);

create table cantor(
id_cantor int auto_increment primary key,
nome varchar(50)
);

/*Criando chave estrangeira na table CD
 no campo id_musica */
alter table cd add constraint musica 
foreign key (id_musica) references musicas(id_musica);

/*Criando chave estrangeira na table Musicas
 no campo compositor */
alter table musicas add constraint compositor
foreign key (compositor) references compositor(id_compositor);

/*Criando chave estrangeira na table Musicas
 no campo cantor */
alter table musicas add constraint cantor
foreign key (cantor) references cantor(id_cantor);

/*constraint compositor primary key (id_compositor)
 um jeito de definir chave primaria*/
 