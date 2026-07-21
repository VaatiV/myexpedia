$(function(){
    const controller = "controllers/bookingclass.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#bookingclasstable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.ClassName !== undefined && row.ClassName !== null ? row.ClassName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.ClassId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.ClassId + "\"><i class=\"fas fa-trash\"></i></button>" +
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
        $("#classid").val(0);
        $("#classname").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", classid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#classname").val(row.ClassName);
                }
                $("#bookingclassdetailsmodal").modal("show");
            });
        } else {
            $("#bookingclassdetailsmodal").modal("show");
        }
    }

    $("#addnewbookingclass").on("click", function(){ openModal(0); });
    $(document).on("click", "#bookingclasstable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#bookingclasstable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", classid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#bookingclassnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savebookingclass").on("click", function(){
        let postData = {
            action: "save",
            classid: $("#classid").val(),
            "classname": $("#classname").val()
        };
        $.post(controller, postData, function(resp){
            $("#bookingclassdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
