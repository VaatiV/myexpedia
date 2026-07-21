<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/traveldocuments.php';

$model = new TravelDocumentsModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['documentid']) ? intval($_POST['documentid']) : 0, isset($_POST['documentname']) ? trim($_POST['documentname']) : '', isset($_POST['documentexpiry']) ? trim($_POST['documentexpiry']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['documentid']) ? intval($_REQUEST['documentid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['documentid']) ? intval($_REQUEST['documentid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['documentname']) ? trim($_REQUEST['documentname']) : '', isset($_REQUEST['expiryfrom']) ? trim($_REQUEST['expiryfrom']) : '', isset($_REQUEST['expiryto']) ? trim($_REQUEST['expiryto']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['documentid']) ? intval($_REQUEST['documentid']) : 0, isset($_REQUEST['documentname']) ? trim($_REQUEST['documentname']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
