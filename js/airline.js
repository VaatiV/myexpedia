$(function(){
    const controller = "controllers/airline.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#airlinetable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.AirlineName !== undefined && row.AirlineName !== null ? row.AirlineName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.AirlineId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.AirlineId + "\"><i class=\"fas fa-trash\"></i></button>" +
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
        $("#airlineid").val(0);
        $("#airlinename").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", airlineid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#airlinename").val(row.AirlineName);
                }
                $("#airlinedetailsmodal").modal("show");
            });
        } else {
            $("#airlinedetailsmodal").modal("show");
        }
    }

    $("#addnewairline").on("click", function(){ openModal(0); });
    $(document).on("click", "#airlinetable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#airlinetable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", airlineid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#airlinenotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#saveairline").on("click", function(){
        let postData = {
            action: "save",
            airlineid: $("#airlineid").val(),
            "airlinename": $("#airlinename").val()
        };
        $.post(controller, postData, function(resp){
            $("#airlinedetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    $("#logo").on("change", function(){
        let file = this.files[0];
        if (!file) return;
        let reader = new FileReader();
        reader.onload = function(ev){
            $("#logopreview").attr("src", ev.target.result).show();
        };
        reader.readAsDataURL(file);
    });

    loadLookups();
    loadTable();
});
