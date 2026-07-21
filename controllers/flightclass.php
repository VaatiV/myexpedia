<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/flightclass.php';

$model = new FlightClassModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['flightclassid']) ? intval($_POST['flightclassid']) : 0, isset($_POST['flightid']) ? intval($_POST['flightid']) : 0, isset($_POST['noofseats']) ? intval($_POST['noofseats']) : 0, isset($_POST['price']) ? floatval($_POST['price']) : 0, isset($_POST['currency']) ? trim($_POST['currency']) : '', isset($_POST['bookingclassid']) ? intval($_POST['bookingclassid']) : 0);
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['flightclassid']) ? intval($_REQUEST['flightclassid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['flightclassid']) ? intval($_REQUEST['flightclassid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0, isset($_REQUEST['bookingclassid']) ? intval($_REQUEST['bookingclassid']) : 0, isset($_REQUEST['pricefrom']) ? floatval($_REQUEST['pricefrom']) : 0, isset($_REQUEST['priceto']) ? floatval($_REQUEST['priceto']) : 0);
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['flightclassid']) ? intval($_REQUEST['flightclassid']) : 0, isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0, isset($_REQUEST['bookingclassid']) ? intval($_REQUEST['bookingclassid']) : 0);
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
