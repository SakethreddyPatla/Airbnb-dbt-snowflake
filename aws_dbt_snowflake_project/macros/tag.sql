{% macro tag(col_name) %}
    case
        when {{ col_name }} < 100 then 'budget'
        when {{ col_name }} >= 100 and {{ col_name }} < 200 then 'mid-range'
        when {{ col_name }} >= 200 then 'luxury'
        else 'unknown'
    end
{% endmacro %}