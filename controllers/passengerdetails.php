<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/passengerdetails.php';

$model = new PassengerDetailsModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['passengerid']) ? intval($_POST['passengerid']) : 0, isset($_POST['bookingclassid']) ? intval($_POST['bookingclassid']) : 0, isset($_POST['documentid']) ? intval($_POST['documentid']) : 0, isset($_POST['firstname']) ? trim($_POST['firstname']) : '', isset($_POST['middlename']) ? trim($_POST['middlename']) : '', isset($_POST['lastname']) ? trim($_POST['lastname']) : '', isset($_POST['gender']) ? trim($_POST['gender']) : '', isset($_POST['dob']) ? trim($_POST['dob']) : '', isset($_POST['agegroupid']) ? intval($_POST['agegroupid']) : 0);
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['passengerid']) ? intval($_REQUEST['passengerid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['passengerid']) ? intval($_REQUEST['passengerid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['firstname']) ? trim($_REQUEST['firstname']) : '', isset($_REQUEST['lastname']) ? trim($_REQUEST['lastname']) : '', isset($_REQUEST['bookingclassid']) ? intval($_REQUEST['bookingclassid']) : 0, isset($_REQUEST['agegroupid']) ? intval($_REQUEST['agegroupid']) : 0, isset($_REQUEST['gender']) ? trim($_REQUEST['gender']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['passengerid']) ? intval($_REQUEST['passengerid']) : 0, isset($_REQUEST['firstname']) ? trim($_REQUEST['firstname']) : '', isset($_REQUEST['lastname']) ? trim($_REQUEST['lastname']) : '', isset($_REQUEST['dob']) ? trim($_REQUEST['dob']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
