$(function(){
    const controller = "controllers/traveldocuments.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#traveldocumentstable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.DocumentName !== undefined && row.DocumentName !== null ? row.DocumentName : "") + "</td>");
tr.append("<td>" + (row.DocumentExpiry !== undefined && row.DocumentExpiry !== null ? row.DocumentExpiry : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.DocumentId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.DocumentId + "\"><i class=\"fas fa-trash\"></i></button>" +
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
        $("#documentid").val(0);
        $("#documentname").val("");
        $("#documentexpiry").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", documentid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#documentname").val(row.DocumentName);
                    $("#documentexpiry").val(row.DocumentExpiry);
                }
                $("#traveldocumentsdetailsmodal").modal("show");
            });
        } else {
            $("#traveldocumentsdetailsmodal").modal("show");
        }
    }

    $("#addnewtraveldocuments").on("click", function(){ openModal(0); });
    $(document).on("click", "#traveldocumentstable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#traveldocumentstable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", documentid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#traveldocumentsnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savetraveldocuments").on("click", function(){
        let postData = {
            action: "save",
            documentid: $("#documentid").val(),
            "documentname": $("#documentname").val(),
            "documentexpiry": $("#documentexpiry").val()
        };
        $.post(controller, postData, function(resp){
            $("#traveldocumentsdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
