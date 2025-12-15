{{! Template for TCL List of list}}
{
    {{#list}}
        {{>TCL_LIST}}
        {{#list_separator}} \{{BI_NEWLINE}}{{/list_separator}}
    {{/list}}
}
