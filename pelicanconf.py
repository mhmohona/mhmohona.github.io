#!/usr/bin/env python
# -*- coding: utf-8 -*- #
from __future__ import unicode_literals

AUTHOR = 'Mahfuza Mohona'
SITENAME = "Mahfuza's Memoization"
SITEURL = ''

PATH = 'content'

TIMEZONE = 'Asia/Dhaka'

DEFAULT_LANG = 'en'

# Feed generation is usually not desired when developing
FEED_ALL_ATOM = None
CATEGORY_FEED_ATOM = None
TRANSLATION_FEED_ATOM = None
AUTHOR_FEED_ATOM = None
AUTHOR_FEED_RSS = None

# Blogroll
LINKS = (('Pelican', 'http://getpelican.com/'),
         ('Python.org', 'http://python.org/'),
         ('Jinja2', 'http://jinja.pocoo.org/'),
         ('You can modify those links in your config file', '#'),)

# Social widget
SOCIAL = (('GitHub', 'https://github.com/mhmohona'),
          ('LinkedIn', 'https://www.linkedin.com/in/mhmohona/'),)

DEFAULT_PAGINATION = 10

# Uncomment following line if you want document-relative URLs when developing
#RELATIVE_URLS = True


THEME = 'theme/elegant'


MARKUP = ('md', 'ipynb')

#PLUGIN_PATH = './plugins'
#PLUGINS = ['ipynb.markup']
#PLUGINS = ['sitemap', 'pelican-ipynb.markup']
#IGNORE_FILES = [".ipynb_checkpoints"] 


#from pelican_jupyter import markup as nb_markup
#PLUGINS = [nb_markup]

#IGNORE_FILES = [".ipynb_checkpoints"]
