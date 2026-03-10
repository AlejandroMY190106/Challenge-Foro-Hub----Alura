create table topicos(
    id bigint not null auto_increment,
    titulo varchar(300) not null,
    mensaje text not null,
    fecha_creacion datetime not null,
    status varchar(50) not null,
    autor varchar(200) not null,
    curso varchar(200) not null,
    primary key(id)
);