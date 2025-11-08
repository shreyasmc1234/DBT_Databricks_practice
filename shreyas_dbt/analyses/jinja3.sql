{%-set apples = ['Gala','Red delicious','Fuji','McIntosh','Honeycrisp'] -%}

{% for i in apples %}
        {% if i != 'Fuji' %}
            {{ i }}
        {% else %}
            i hate {{ i }}

        {% endif %}
{% endfor %}