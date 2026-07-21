$(function(){
    const controller = "controllers/flight.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#flighttable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.DepartureAirportName !== undefined && row.DepartureAirportName !== null ? row.DepartureAirportName : "") + "</td>");
tr.append("<td>" + (row.ArrivalAirportName !== undefined && row.ArrivalAirportName !== null ? row.ArrivalAirportName : "") + "</td>");
tr.append("<td>" + (row.AirlineName !== undefined && row.AirlineName !== null ? row.AirlineName : "") + "</td>");
tr.append("<td>" + (row.DepartureTime !== undefined && row.DepartureTime !== null ? row.DepartureTime : "") + "</td>");
tr.append("<td>" + (row.ArrivalTime !== undefined && row.ArrivalTime !== null ? row.ArrivalTime : "") + "</td>");
tr.append("<td>" + (row.TotalSeats !== undefined && row.TotalSeats !== null ? row.TotalSeats : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.FlightId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.FlightId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        xpLoadLookup("controllers/airport.php", "#departureairportid", "AirportId", "AirportName", "-- Select Departure Airport --");
        xpLoadLookup("controllers/airport.php", "#arrivalairportid", "AirportId", "AirportName", "-- Select Arrival Airport --");
        xpLoadLookup("controllers/city.php", "#departurecityid", "CityId", "CityName", "-- Select Departure City --");
        xpLoadLookup("controllers/city.php", "#destinationcityid", "CityId", "CityName", "-- Select Destination City --");
        xpLoadLookup("controllers/airline.php", "#airlineid", "AirlineId", "AirlineName", "-- Select Airline --");
    }

    function resetForm(){
        $("#flightid").val(0);
        $("#departureairportid").val("0");
        $("#arrivalairportid").val("0");
        $("#departurecityid").val("0");
        $("#destinationcityid").val("0");
        $("#airlineid").val("0");
        $("#departuretime").val("");
        $("#arrivaltime").val("");
        $("#duration").val("");
        $("#totalseats").val("");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", flightid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#departureairportid").val(row.DepartureAirportId);
                    $("#arrivalairportid").val(row.ArrivalAirportId);
                    $("#departurecityid").val(row.DepartureCityId);
                    $("#destinationcityid").val(row.DestinationCityId);
                    $("#airlineid").val(row.AirlineId);
                    $("#departuretime").val(row.DepartureTime);
                    $("#arrivaltime").val(row.ArrivalTime);
                    $("#duration").val(row.Duration);
                    $("#totalseats").val(row.TotalSeats);
                }
                $("#flightdetailsmodal").modal("show");
            });
        } else {
            $("#flightdetailsmodal").modal("show");
        }
    }

    $("#addnewflight").on("click", function(){ openModal(0); });
    $(document).on("click", "#flighttable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#flighttable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", flightid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#flightnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#saveflight").on("click", function(){
        let postData = {
            action: "save",
            flightid: $("#flightid").val(),
            "departureairportid": $("#departureairportid").val(),
            "arrivalairportid": $("#arrivalairportid").val(),
            "departurecityid": $("#departurecityid").val(),
            "destinationcityid": $("#destinationcityid").val(),
            "airlineid": $("#airlineid").val(),
            "departuretime": $("#departuretime").val(),
            "arrivaltime": $("#arrivaltime").val(),
            "duration": $("#duration").val(),
            "totalseats": $("#totalseats").val()
        };
        $.post(controller, postData, function(resp){
            $("#flightdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
