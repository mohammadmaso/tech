{% if entry.name in design.column_starts %}
#colbreak()
{% endif %}
#block(breakable: false)[
  #strong[{{ entry.name }}]
  {% for highlight in entry.highlights %}

  - {{ highlight }}
  {% endfor %}
]
