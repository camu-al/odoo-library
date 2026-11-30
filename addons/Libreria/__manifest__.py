# -*- coding: utf-8 -*-
{
    'name': "Libreria",
    'summary': "Catálogo personal de mangas y libros con portadas, géneros, autores y seguimiento de lectura.",
    'description': """
Biblioteca personal para Odoo 18
================================

* Mangas y libros con portada, géneros, autores y favoritos.
* Seguimiento de lectura y de capítulos.
* Vistas kanban (galería), lista y formulario en español.
""",
    'author': "Libreria contributors",
    'category': 'Productivity',
    'version': '18.0.1.0.0',

    'depends': [
        'base',
        'contacts',
        'mail',
    ],

    'data': [   
        # Security
        'security/ir.model.access.csv',

        # Views
        'views/views.xml',
    ],

    'demo': [
        'demo/demo.xml',  
    ],

    'assets': {
        'web.assets_backend': [
            'Libreria/static/src/scss/manga_gallery.scss',
            'Libreria/static/src/chapter_stepper/chapter_stepper.scss',
            'Libreria/static/src/chapter_stepper/chapter_stepper.js',
            'Libreria/static/src/chapter_stepper/chapter_stepper.xml',
        ],
    },

    'application': True,
    'installable': True,
    'license': 'LGPL-3',
}
