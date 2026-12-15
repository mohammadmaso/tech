#block(breakable: false)[
  #strong[{{ entry.company }}] \
  {{ entry.position }} \
  #emph[{{ entry.date_and_location_column }}]
]
{% for highlight in entry.highlights %}
- {{ highlight }}
{% endfor %}
