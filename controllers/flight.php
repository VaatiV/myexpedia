<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/flight.php';

$model = new FlightModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['flightid']) ? intval($_POST['flightid']) : 0, isset($_POST['departureairportid']) ? intval($_POST['departureairportid']) : 0, isset($_POST['arrivalairportid']) ? intval($_POST['arrivalairportid']) : 0, isset($_POST['departurecityid']) ? intval($_POST['departurecityid']) : 0, isset($_POST['destinationcityid']) ? intval($_POST['destinationcityid']) : 0, isset($_POST['airlineid']) ? intval($_POST['airlineid']) : 0, isset($_POST['departuretime']) ? trim($_POST['departuretime']) : '', isset($_POST['arrivaltime']) ? trim($_POST['arrivaltime']) : '', isset($_POST['duration']) ? trim($_POST['duration']) : '', isset($_POST['totalseats']) ? intval($_POST['totalseats']) : 0);
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['departurecityid']) ? intval($_REQUEST['departurecityid']) : 0, isset($_REQUEST['destinationcityid']) ? intval($_REQUEST['destinationcityid']) : 0, isset($_REQUEST['airlineid']) ? intval($_REQUEST['airlineid']) : 0, isset($_REQUEST['departureairportid']) ? intval($_REQUEST['departureairportid']) : 0, isset($_REQUEST['arrivalairportid']) ? intval($_REQUEST['arrivalairportid']) : 0);
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0, isset($_REQUEST['departureairportid']) ? intval($_REQUEST['departureairportid']) : 0, isset($_REQUEST['arrivalairportid']) ? intval($_REQUEST['arrivalairportid']) : 0, isset($_REQUEST['airlineid']) ? intval($_REQUEST['airlineid']) : 0, isset($_REQUEST['departuretime']) ? trim($_REQUEST['departuretime']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
