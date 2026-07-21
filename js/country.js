$(function(){
    const controller = "controllers/country.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#countrytable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.CountryName !== undefined && row.CountryName !== null ? row.CountryName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.CountryId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.CountryId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        // no dropdown lookups for this entity
    }

    function resetForm(){
        $("#countryid").val(0);
        $("#countryname").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", countryid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#countryname").val(row.CountryName);
                }
                $("#countrydetailsmodal").modal("show");
            });
        } else {
            $("#countrydetailsmodal").modal("show");
        }
    }

    $("#addnewcountry").on("click", function(){ openModal(0); });
    $(document).on("click", "#countrytable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#countrytable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", countryid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#countrynotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savecountry").on("click", function(){
        let postData = {
            action: "save",
            countryid: $("#countryid").val(),
            "countryname": $("#countryname").val()
        };
        $.post(controller, postData, function(resp){
            $("#countrydetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
