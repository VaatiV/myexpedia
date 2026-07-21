<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/airline.php';

$model = new AirlineModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['airlineid']) ? intval($_POST['airlineid']) : 0, isset($_POST['airlinename']) ? trim($_POST['airlinename']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['airlineid']) ? intval($_REQUEST['airlineid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['airlineid']) ? intval($_REQUEST['airlineid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['airlinename']) ? trim($_REQUEST['airlinename']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['airlineid']) ? intval($_REQUEST['airlineid']) : 0, isset($_REQUEST['airlinename']) ? trim($_REQUEST['airlinename']) : '');
        break;

    case 'uploadlogo':
        $id = isset($_POST['airlineid']) ? intval($_POST['airlineid']) : 0;
        $name = isset($_POST['airlinename']) ? trim($_POST['airlinename']) : '';
        $logo = null;
        if (isset($_FILES['logo']) && $_FILES['logo']['error'] === UPLOAD_ERR_OK) {
            $logo = file_get_contents($_FILES['logo']['tmp_name']);
        }
        echo $model->saveLogo($id, $name, $logo);
        break;

    case 'getlogo':
        $id = isset($_REQUEST['airlineid']) ? intval($_REQUEST['airlineid']) : 0;
        $rows = $model->getLogo($id);
        if (!empty($rows) && !empty($rows[0]['AirlineLogo'])) {
            header('Content-Type: image/png');
            echo $rows[0]['AirlineLogo'];
        }
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
