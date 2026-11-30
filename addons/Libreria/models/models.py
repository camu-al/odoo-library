# -*- coding: utf-8 -*-
from odoo import models, fields, api


class Manga(models.Model):
    _name = "libreria.manga"
    _description = "Mangas de la Librería"

    name = fields.Char(string="Título", index=True)
    capitulos = fields.Integer(string="Capítulos")
    is_favorite = fields.Selection(
        [("no", "Otros"), ("si", "Favoritos")], string="Favorito", default="no"
    )  # Sin el compute
    type = fields.Selection(
        [("1", "Manga"), ("2", "Manhua"), ("3", "Manhwa")], string="Tipo"
    )

    lectura = fields.Selection(
        [("leido", "Leído"), ("no_leido", "Pendiente")], string="Lectura"
    )

    estado_publicacion = fields.Selection(
        [("publicandose", "Publicándose"), ("finalizado", "Finalizado")],
        string="Estado",
    )

    genero_ids = fields.Many2many("libreria.genero", string="Géneros")

    image = fields.Image(string="Portada", max_width=512, max_height=512)
    autor_ids = fields.Many2many("libreria.autor", string="Autores")


class Libro(models.Model):
    _name = "libreria.libro"
    _description = "Libros de la Librería"

    name = fields.Char(string="Título", index=True)
    is_favorite = fields.Selection(
        [("no", "Otros"), ("si", "Favoritos")], string="Favorito", default="no"
    )
    paginas = fields.Integer(string="Páginas")
    lectura = fields.Selection(
        [("no_leido", "Pendiente"), ("leyendo", "Leyendo"), ("leido", "Leído")],
        string="Lectura",
        default="no_leido",
    )
    genero_ids = fields.Many2many("libreria.genero.libro", string="Géneros")

    image = fields.Image(string="Portada", max_width=512, max_height=512)
    autor = fields.Char(string="Autor/a")


class Genero(models.Model):
    _name = "libreria.genero"
    _description = "Géneros de Mangas"

    name = fields.Char(string="Nombre", required=True, index=True)
    color = fields.Integer(string="Color")


class GeneroLibro(models.Model):
    _name = "libreria.genero.libro"
    _description = "Géneros de Libros"

    name = fields.Char(string="Nombre", required=True, index=True)
    color = fields.Integer(string="Color")


class Autor(models.Model):
    _name = "libreria.autor"
    _description = "Autores de la Librería"

    name = fields.Char(string="Nombre del Autor", required=True)
    imagen = fields.Binary(string="Foto del Autor")
    fecha_nacimiento = fields.Date(string="Fecha de Nacimiento")
    pais_origen = fields.Char(string="País de Origen")
    biografia = fields.Text(string="Biografía")

    libro_ids = fields.Many2many("libreria.libro", string="Libros del Autor")
