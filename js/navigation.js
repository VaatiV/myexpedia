// Shared navigation bar, injected into every page's <nav id="xpedia-nav">.
$(function () {
    const modules = [
        { href: "dashboard.php", label: "Dashboard" },
        { href: "country.html", label: "Countries" },
        { href: "city.html", label: "Cities" },
        { href: "airport.html", label: "Airports" },
        { href: "airline.html", label: "Airlines" },
        { href: "flight.html", label: "Flights" },
        { href: "flightclass.html", label: "Flight Classes" },
        { href: "bookingclass.html", label: "Booking Classes" },
        { href: "bookingtype.html", label: "Booking Types" },
        { href: "paymentmethod.html", label: "Payment Methods" },
        { href: "passengeragegroup.html", label: "Age Groups" },
        { href: "traveldocuments.html", label: "Travel Documents" },
        { href: "passengerdetails.html", label: "Passengers" },
        { href: "flightbooking.html", label: "Bookings" },
    ];

    const currentPage = window.location.pathname.split("/").pop() || "dashboard.php";

    let brand = '<a class="navbar-brand" href="dashboard.php"><i class="fas fa-plane"></i> Xpedia</a>';
    let toggler =
        '<button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#xpedia-nav-links">' +
        '<span class="navbar-toggler-icon"></span></button>';

    let links = '<div class="collapse navbar-collapse" id="xpedia-nav-links"><ul class="navbar-nav">';
    $.each(modules, function (i, m) {
        let active = m.href === currentPage ? " active" : "";
        links +=
            '<li class="nav-item' + active + '"><a class="nav-link" href="' + m.href + '">' + m.label + "</a></li>";
    });
    links += "</ul></div>";

    $("#xpedia-nav").html(brand + toggler + links);
});
