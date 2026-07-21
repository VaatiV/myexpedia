<?php require_once __DIR__ . '/models/db.php'; ?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Xpedia - Dashboard</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.6.2/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<link rel="stylesheet" href="css/xpedia.css">
</head>
<body>
<div class="container-fluid">
<nav class="navbar navbar-expand-lg navbar-light bg-light mb-3" id="xpedia-nav"></nav>
<h4 class="mb-4">Welcome to Xpedia</h4>
<div class="row" id="dashboard-cards">

<div class="col-md-3 mb-3"><a href="country.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-globe fa-2x mb-2 text-primary"></i><h6 class="card-title">Countries</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="city.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-city fa-2x mb-2 text-primary"></i><h6 class="card-title">Cities</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="airport.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-plane-departure fa-2x mb-2 text-primary"></i><h6 class="card-title">Airports</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="airline.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-plane fa-2x mb-2 text-primary"></i><h6 class="card-title">Airlines</h6></div></div></a></div>

<div class="col-md-3 mb-3"><a href="flight.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-route fa-2x mb-2 text-success"></i><h6 class="card-title">Flights</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="flightclass.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-chair fa-2x mb-2 text-success"></i><h6 class="card-title">Flight Classes</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="bookingclass.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-layer-group fa-2x mb-2 text-success"></i><h6 class="card-title">Booking Classes</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="bookingtype.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-tags fa-2x mb-2 text-success"></i><h6 class="card-title">Booking Types</h6></div></div></a></div>

<div class="col-md-3 mb-3"><a href="paymentmethod.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-credit-card fa-2x mb-2 text-warning"></i><h6 class="card-title">Payment Methods</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="passengeragegroup.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-users fa-2x mb-2 text-warning"></i><h6 class="card-title">Age Groups</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="traveldocuments.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-passport fa-2x mb-2 text-warning"></i><h6 class="card-title">Travel Documents</h6></div></div></a></div>
<div class="col-md-3 mb-3"><a href="passengerdetails.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-user fa-2x mb-2 text-warning"></i><h6 class="card-title">Passengers</h6></div></div></a></div>

<div class="col-md-3 mb-3"><a href="flightbooking.html" class="text-decoration-none"><div class="card"><div class="card-body"><i class="fas fa-ticket-alt fa-2x mb-2 text-danger"></i><h6 class="card-title">Bookings</h6></div></div></a></div>

</div>
</div>
</body>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.1/umd/popper.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.6.2/js/bootstrap.min.js"></script>
<script src="js/common.js"></script>
<script src="js/navigation.js"></script>
</html>
