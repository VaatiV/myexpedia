<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/bookingtype.php';

$model = new BookingTypeModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['typeid']) ? intval($_POST['typeid']) : 0, isset($_POST['typename']) ? trim($_POST['typename']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['typeid']) ? intval($_REQUEST['typeid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['typeid']) ? intval($_REQUEST['typeid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['typename']) ? trim($_REQUEST['typename']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['typeid']) ? intval($_REQUEST['typeid']) : 0, isset($_REQUEST['typename']) ? trim($_REQUEST['typename']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
