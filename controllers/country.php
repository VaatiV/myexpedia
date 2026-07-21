<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/country.php';

$model = new CountryModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['countryid']) ? intval($_POST['countryid']) : 0, isset($_POST['countryname']) ? trim($_POST['countryname']) : '');
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['countryid']) ? intval($_REQUEST['countryid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['countryid']) ? intval($_REQUEST['countryid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['countryname']) ? trim($_REQUEST['countryname']) : '');
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['countryid']) ? intval($_REQUEST['countryid']) : 0, isset($_REQUEST['countryname']) ? trim($_REQUEST['countryname']) : '');
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
