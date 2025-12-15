#register_app_var \
#                 -name app_var_name \
#                 -type enum|bool|string|int|uint|double \
#                 -desc "a brief description of app_var_name" \
#                 -class <registered app_var_class> \
#                 -group <string: high level functionality group> \
#                 -values {allowed_values} \
#                 -range {allowed_range} \
#                 -versions {release_versions} \
#                 -keywords {list of keywords useful for search} \
#                 -visibility {}
#
# name and type are required. desc is highly recommended. Others are optional

#register_app_var_class -name internal -strict yes -default yes -visibility no
#register_app_var_class -name public -strict no -visibility yes
#register_app_var_class -name debug -strict yes -visibility no
#register_app_var_class -name lca -strict no -visibility yes


register_app_var -name int_app_var \
                 -type int \
                 -desc "dummy app var for testing"

