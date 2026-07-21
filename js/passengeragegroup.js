$(function(){
    const controller = "controllers/passengeragegroup.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#passengeragegrouptable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.GroupName !== undefined && row.GroupName !== null ? row.GroupName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.GroupId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.GroupId + "\"><i class=\"fas fa-trash\"></i></button>" +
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
        $("#groupid").val(0);
        $("#groupname").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", groupid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#groupname").val(row.GroupName);
                }
                $("#passengeragegroupdetailsmodal").modal("show");
            });
        } else {
            $("#passengeragegroupdetailsmodal").modal("show");
        }
    }

    $("#addnewpassengeragegroup").on("click", function(){ openModal(0); });
    $(document).on("click", "#passengeragegrouptable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#passengeragegrouptable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", groupid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#passengeragegroupnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savepassengeragegroup").on("click", function(){
        let postData = {
            action: "save",
            groupid: $("#groupid").val(),
            "groupname": $("#groupname").val()
        };
        $.post(controller, postData, function(resp){
            $("#passengeragegroupdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
