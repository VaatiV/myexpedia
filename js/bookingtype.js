$(function(){
    const controller = "controllers/bookingtype.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#bookingtypetable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.TypeName !== undefined && row.TypeName !== null ? row.TypeName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.TypeId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.TypeId + "\"><i class=\"fas fa-trash\"></i></button>" +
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
        $("#typeid").val(0);
        $("#typename").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", typeid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#typename").val(row.TypeName);
                }
                $("#bookingtypedetailsmodal").modal("show");
            });
        } else {
            $("#bookingtypedetailsmodal").modal("show");
        }
    }

    $("#addnewbookingtype").on("click", function(){ openModal(0); });
    $(document).on("click", "#bookingtypetable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#bookingtypetable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", typeid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#bookingtypenotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savebookingtype").on("click", function(){
        let postData = {
            action: "save",
            typeid: $("#typeid").val(),
            "typename": $("#typename").val()
        };
        $.post(controller, postData, function(resp){
            $("#bookingtypedetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
