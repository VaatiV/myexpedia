<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/flightbooking.php';

$model = new FlightBookingModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['flightbookingid']) ? intval($_POST['flightbookingid']) : 0, isset($_POST['flightid']) ? intval($_POST['flightid']) : 0, isset($_POST['bookingdate']) ? trim($_POST['bookingdate']) : '', isset($_POST['paymentmethodid']) ? intval($_POST['paymentmethodid']) : 0, isset($_POST['bookingtypeid']) ? intval($_POST['bookingtypeid']) : 0, isset($_POST['agegroupid']) ? intval($_POST['agegroupid']) : 0, isset($_POST['passengerid']) ? intval($_POST['passengerid']) : 0);
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['flightbookingid']) ? intval($_REQUEST['flightbookingid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['flightbookingid']) ? intval($_REQUEST['flightbookingid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0, isset($_REQUEST['passengerid']) ? intval($_REQUEST['passengerid']) : 0, isset($_REQUEST['bookingtypeid']) ? intval($_REQUEST['bookingtypeid']) : 0, isset($_REQUEST['paymentmethodid']) ? intval($_REQUEST['paymentmethodid']) : 0, isset($_REQUEST['datefrom']) ? trim($_REQUEST['datefrom']) : '', isset($_REQUEST['dateto']) ? trim($_REQUEST['dateto']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['flightbookingid']) ? intval($_REQUEST['flightbookingid']) : 0, isset($_REQUEST['flightid']) ? intval($_REQUEST['flightid']) : 0, isset($_REQUEST['passengerid']) ? intval($_REQUEST['passengerid']) : 0);
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
