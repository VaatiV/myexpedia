$(function(){
    const controller = "controllers/airport.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#airporttable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.AirportName !== undefined && row.AirportName !== null ? row.AirportName : "") + "</td>");
tr.append("<td>" + (row.CityName !== undefined && row.CityName !== null ? row.CityName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.AirportId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.AirportId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        xpLoadLookup("controllers/city.php", "#cityid", "CityId", "CityName", "-- Select City --");
    }

    function resetForm(){
        $("#airportid").val(0);
        $("#airportname").val("");
        $("#cityid").val("0");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", airportid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#airportname").val(row.AirportName);
                    $("#cityid").val(row.CityId);
                }
                $("#airportdetailsmodal").modal("show");
            });
        } else {
            $("#airportdetailsmodal").modal("show");
        }
    }

    $("#addnewairport").on("click", function(){ openModal(0); });
    $(document).on("click", "#airporttable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#airporttable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", airportid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#airportnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#saveairport").on("click", function(){
        let postData = {
            action: "save",
            airportid: $("#airportid").val(),
            "airportname": $("#airportname").val(),
            "cityid": $("#cityid").val()
        };
        $.post(controller, postData, function(resp){
            $("#airportdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
