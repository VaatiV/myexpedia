<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/paymentmethod.php';

$model = new PaymentMethodModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['methodid']) ? intval($_POST['methodid']) : 0, isset($_POST['methodname']) ? trim($_POST['methodname']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['methodid']) ? intval($_REQUEST['methodid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['methodid']) ? intval($_REQUEST['methodid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['methodname']) ? trim($_REQUEST['methodname']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['methodid']) ? intval($_REQUEST['methodid']) : 0, isset($_REQUEST['methodname']) ? trim($_REQUEST['methodname']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
