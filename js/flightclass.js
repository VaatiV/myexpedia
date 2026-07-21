$(function(){
    const controller = "controllers/flightclass.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#flightclasstable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.FlightId !== undefined && row.FlightId !== null ? row.FlightId : "") + "</td>");
tr.append("<td>" + (row.ClassName !== undefined && row.ClassName !== null ? row.ClassName : "") + "</td>");
tr.append("<td>" + (row.NoOfSeats !== undefined && row.NoOfSeats !== null ? row.NoOfSeats : "") + "</td>");
tr.append("<td>" + (row.Price !== undefined && row.Price !== null ? row.Price : "") + "</td>");
tr.append("<td>" + (row.Currency !== undefined && row.Currency !== null ? row.Currency : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.FlightClassId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.FlightClassId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        xpLoadLookup("controllers/flight.php", "#flightid", "FlightId", "FlightId", "-- Select Flight --");
        xpLoadLookup("controllers/bookingclass.php", "#bookingclassid", "ClassId", "ClassName", "-- Select Booking Class --");
    }

    function resetForm(){
        $("#flightclassid").val(0);
        $("#flightid").val("0");
        $("#bookingclassid").val("0");
        $("#noofseats").val("");
        $("#price").val("");
        $("#currency").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", flightclassid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#flightid").val(row.FlightId);
                    $("#bookingclassid").val(row.BookingClassId);
                    $("#noofseats").val(row.NoOfSeats);
                    $("#price").val(row.Price);
                    $("#currency").val(row.Currency);
                }
                $("#flightclassdetailsmodal").modal("show");
            });
        } else {
            $("#flightclassdetailsmodal").modal("show");
        }
    }

    $("#addnewflightclass").on("click", function(){ openModal(0); });
    $(document).on("click", "#flightclasstable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#flightclasstable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", flightclassid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#flightclassnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#saveflightclass").on("click", function(){
        let postData = {
            action: "save",
            flightclassid: $("#flightclassid").val(),
            "flightid": $("#flightid").val(),
            "bookingclassid": $("#bookingclassid").val(),
            "noofseats": $("#noofseats").val(),
            "price": $("#price").val(),
            "currency": $("#currency").val()
        };
        $.post(controller, postData, function(resp){
            $("#flightclassdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
