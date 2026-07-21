$(function(){
    const controller = "controllers/passengerdetails.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#passengerdetailstable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.FirstName !== undefined && row.FirstName !== null ? row.FirstName : "") + "</td>");
tr.append("<td>" + (row.LastName !== undefined && row.LastName !== null ? row.LastName : "") + "</td>");
tr.append("<td>" + (row.ClassName !== undefined && row.ClassName !== null ? row.ClassName : "") + "</td>");
tr.append("<td>" + (row.GroupName !== undefined && row.GroupName !== null ? row.GroupName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.PassengerId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.PassengerId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        xpLoadLookup("controllers/bookingclass.php", "#bookingclassid", "ClassId", "ClassName", "-- Select Booking Class --");
        xpLoadLookup("controllers/traveldocuments.php", "#documentid", "DocumentId", "DocumentName", "-- Select Travel Document --");
        xpLoadLookup("controllers/passengeragegroup.php", "#agegroupid", "GroupId", "GroupName", "-- Select Age Group --");
    }

    function resetForm(){
        $("#passengerid").val(0);
        $("#bookingclassid").val("0");
        $("#documentid").val("0");
        $("#firstname").val("");
        $("#middlename").val("");
        $("#lastname").val("");
        $("#gender").val("");
        $("#dob").val("");
        $("#agegroupid").val("0");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", passengerid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#bookingclassid").val(row.BookingClassId);
                    $("#documentid").val(row.DocumentId);
                    $("#firstname").val(row.FirstName);
                    $("#middlename").val(row.MiddleName);
                    $("#lastname").val(row.LastName);
                    $("#gender").val(row.Gender);
                    $("#dob").val(row.DOB);
                    $("#agegroupid").val(row.AgeGroupId);
                }
                $("#passengerdetailsdetailsmodal").modal("show");
            });
        } else {
            $("#passengerdetailsdetailsmodal").modal("show");
        }
    }

    $("#addnewpassengerdetails").on("click", function(){ openModal(0); });
    $(document).on("click", "#passengerdetailstable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#passengerdetailstable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", passengerid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#passengerdetailsnotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savepassengerdetails").on("click", function(){
        let postData = {
            action: "save",
            passengerid: $("#passengerid").val(),
            "bookingclassid": $("#bookingclassid").val(),
            "documentid": $("#documentid").val(),
            "firstname": $("#firstname").val(),
            "middlename": $("#middlename").val(),
            "lastname": $("#lastname").val(),
            "gender": $("#gender").val(),
            "dob": $("#dob").val(),
            "agegroupid": $("#agegroupid").val()
        };
        $.post(controller, postData, function(resp){
            $("#passengerdetailsdetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
