<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/bookingclass.php';

$model = new BookingClassModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['classid']) ? intval($_POST['classid']) : 0, isset($_POST['classname']) ? trim($_POST['classname']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['classid']) ? intval($_REQUEST['classid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['classid']) ? intval($_REQUEST['classid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['classname']) ? trim($_REQUEST['classname']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['classid']) ? intval($_REQUEST['classid']) : 0, isset($_REQUEST['classname']) ? trim($_REQUEST['classname']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
