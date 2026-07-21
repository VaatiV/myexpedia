<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/city.php';

$model = new CityModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['cityid']) ? intval($_POST['cityid']) : 0, isset($_POST['cityname']) ? trim($_POST['cityname']) : '', isset($_POST['countryid']) ? intval($_POST['countryid']) : 0);
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['cityid']) ? intval($_REQUEST['cityid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['cityid']) ? intval($_REQUEST['cityid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['cityname']) ? trim($_REQUEST['cityname']) : '', isset($_REQUEST['countryid']) ? intval($_REQUEST['countryid']) : 0);
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['cityid']) ? intval($_REQUEST['cityid']) : 0, isset($_REQUEST['cityname']) ? trim($_REQUEST['cityname']) : '', isset($_REQUEST['countryid']) ? intval($_REQUEST['countryid']) : 0);
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
