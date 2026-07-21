<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/passengeragegroup.php';

$model = new PassengerAgeGroupModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['groupid']) ? intval($_POST['groupid']) : 0, isset($_POST['groupname']) ? trim($_POST['groupname']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['groupid']) ? intval($_REQUEST['groupid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['groupid']) ? intval($_REQUEST['groupid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['groupname']) ? trim($_REQUEST['groupname']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['groupid']) ? intval($_REQUEST['groupid']) : 0, isset($_REQUEST['groupname']) ? trim($_REQUEST['groupname']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
