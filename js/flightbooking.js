$(function(){
    const controller = "controllers/flightbooking.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#flightbookingtable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.FlightId !== undefined && row.FlightId !== null ? row.FlightId : "") + "</td>");
tr.append("<td>" + (row.BookingDate !== undefined && row.BookingDate !== null ? row.BookingDate : "") + "</td>");
tr.append("<td>" + (row.MethodName !== undefined && row.MethodName !== null ? row.MethodName : "") + "</td>");
tr.append("<td>" + (row.TypeName !== undefined && row.TypeName !== null ? row.TypeName : "") + "</td>");
tr.append("<td>" + (row.FirstName !== undefined && row.FirstName !== null ? row.FirstName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.FlightBookingId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.FlightBookingId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        xpLoadLookup("controllers/flight.php", "#flightid", "FlightId", "FlightId", "-- Select Flight --");
        xpLoadLookup("controllers/passengerdetails.php", "#passengerid", "PassengerId", "FirstName", "-- Select Passenger --");
        xpLoadLookup("controllers/paymentmethod.php", "#paymentmethodid", "MethodId", "MethodName", "-- Select Payment Method --");
        xpLoadLookup("controllers/bookingtype.php", "#bookingtypeid", "TypeId", "TypeName", "-- Select Booking Type --");
        xpLoadLookup("controllers/passengeragegroup.php", "#agegroupid", "GroupId", "GroupName", "-- Select Age Group --");
    }

    function resetForm(){
        $("#flightbookingid").val(0);
        $("#flightid").val("0");
        $("#passengerid").val("0");
        $("#bookingdate").val("");
        $("#paymentmethodid").val("0");
        $("#bookingtypeid").val("0");
        $("#agegroupid").val("0");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", flightbookingid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#flightid").val(row.FlightId);
                    $("#passengerid").val(row.PassengerId);
                    $("#bookingdate").val(row.BookingDate);
                    $("#paymentmethodid").val(row.PaymentMethodId);
                    $("#bookingtypeid").val(row.BookingTypeId);
                    $("#agegroupid").val(row.AgeGroupId);
                }
                $("#flightbookingdetailsmodal").modal("show");
            });
        } else {
            $("#flightbookingdetailsmodal").modal("show");
        }
    }

    $("#addnewflightbooking").on("click", function(){ openModal(0); });
    $(document).on("click", "#flightbookingtable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#flightbookingtable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", flightbookingid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#flightbookingnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#saveflightbooking").on("click", function(){
        let postData = {
            action: "save",
            flightbookingid: $("#flightbookingid").val(),
            "flightid": $("#flightid").val(),
            "passengerid": $("#passengerid").val(),
            "bookingdate": $("#bookingdate").val(),
            "paymentmethodid": $("#paymentmethodid").val(),
            "bookingtypeid": $("#bookingtypeid").val(),
            "agegroupid": $("#agegroupid").val()
        };
        $.post(controller, postData, function(resp){
            $("#flightbookingdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
