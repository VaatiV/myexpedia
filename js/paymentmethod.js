$(function(){
    const controller = "controllers/paymentmethod.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#paymentmethodtable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.MethodName !== undefined && row.MethodName !== null ? row.MethodName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.MethodId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.MethodId + "\"><i class=\"fas fa-trash\"></i></button>" +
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
        $("#methodid").val(0);
        $("#methodname").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", methodid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#methodname").val(row.MethodName);
                }
                $("#paymentmethoddetailsmodal").modal("show");
            });
        } else {
            $("#paymentmethoddetailsmodal").modal("show");
        }
    }

    $("#addnewpaymentmethod").on("click", function(){ openModal(0); });
    $(document).on("click", "#paymentmethodtable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#paymentmethodtable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", methodid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#paymentmethodnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savepaymentmethod").on("click", function(){
        let postData = {
            action: "save",
            methodid: $("#methodid").val(),
            "methodname": $("#methodname").val()
        };
        $.post(controller, postData, function(resp){
            $("#paymentmethoddetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
