$(function(){
    const controller = "controllers/city.php";

    function loadTable(){
        $.get(controller, {action: "get"}, function(resp){
            let data = typeof resp === "string" ? JSON.parse(resp) : resp;
            let $tbody = $("#citytable tbody");
            $tbody.empty();
            $.each(data, function(i, row){
                let tr = $("<tr>");
                tr.append("<td>" + (i + 1) + "</td>");
                tr.append("<td>" + (row.CityName !== undefined && row.CityName !== null ? row.CityName : "") + "</td>");
tr.append("<td>" + (row.CountryName !== undefined && row.CountryName !== null ? row.CountryName : "") + "</td>");
                tr.append(
                    "<td>" +
                    "<button class=\"btn btn-sm btn-primary edit-btn\" data-id=\"" + row.CityId + "\"><i class=\"fas fa-edit\"></i></button> " +
                    "<button class=\"btn btn-sm btn-outline-danger delete-btn\" data-id=\"" + row.CityId + "\"><i class=\"fas fa-trash\"></i></button>" +
                    "</td>"
                );
                $tbody.append(tr);
            });
        });
    }

    function loadLookups(){
        xpLoadLookup("controllers/country.php", "#countryid", "CountryId", "CountryName", "-- Select Country --");
    }

    function resetForm(){
        $("#cityid").val(0);
        $("#cityname").val("");
        $("#countryid").val("0");
        $("#notifications").empty();
        $("#logopreview").hide();
    }

    function openModal(id){
        resetForm();
        if (id) {
            $.get(controller, {action: "get", cityid: id}, function(resp){
                let data = typeof resp === "string" ? JSON.parse(resp) : resp;
                if (data.length) {
                    let row = data[0];
                    $("#cityname").val(row.CityName);
                    $("#countryid").val(row.CountryId);
                }
                $("#citydetailsmodal").modal("show");
            });
        } else {
            $("#citydetailsmodal").modal("show");
        }
    }

    $("#addnewcity").on("click", function(){ openModal(0); });
    $(document).on("click", "#citytable .edit-btn", function(){ openModal($(this).data("id")); });
    $(document).on("click", "#citytable .delete-btn", function(){
        if (!confirm("Are you sure you want to delete this record?")) return;
        $.post(controller, {action: "delete", cityid: $(this).data("id")}, function(){
            loadTable();
        }).fail(function(){
            xpAlert("#citynotifications", "Could not delete this record. It may be referenced elsewhere.");
        });
    });

    $("#savecity").on("click", function(){
        let postData = {
            action: "save",
            cityid: $("#cityid").val(),
            "cityname": $("#cityname").val(),
            "countryid": $("#countryid").val()
        };
        $.post(controller, postData, function(resp){
            $("#citydetailsmodal").modal("hide");
            loadTable();
        }).fail(function(){
            xpAlert("#notifications", "Something went wrong while saving. Please try again.");
        });
    });

    loadLookups();
    loadTable();
});
