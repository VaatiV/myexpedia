// Shared helpers used by every entity page in Xpedia.

// Loads options for a <select> from a controller's "get" action.
function xpLoadLookup(url, selector, valueField, textField, placeholder) {
    return $.get(url, { action: "get" }, function (resp) {
        let data = typeof resp === "string" ? JSON.parse(resp) : resp;
        let $select = $(selector);
        let current = $select.val();
        $select.empty();
        $select.append('<option value="0">' + placeholder + "</option>");
        $.each(data, function (i, row) {
            $select.append(
                '<option value="' + row[valueField] + '">' + row[textField] + "</option>"
            );
        });
        if (current) {
            $select.val(current);
        }
    });
}

// Shows a dismissible Bootstrap alert inside the given container.
function xpAlert(container, message, type) {
    type = type || "danger";
    $(container).html(
        '<div class="alert alert-' +
            type +
            ' alert-dismissible fade show" role="alert">' +
            message +
            '<button type="button" class="close" data-dismiss="alert">&times;</button></div>'
    );
}
