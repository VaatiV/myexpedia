<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../models/airport.php';

$model = new AirportModel();
$action = isset($_REQUEST['action']) ? $_REQUEST['action'] : '';

switch ($action) {
    case 'save':
        echo $model->save(isset($_POST['airportid']) ? intval($_POST['airportid']) : 0, isset($_POST['airportname']) ? trim($_POST['airportname']) : '', isset($_POST['cityid']) ? intval($_POST['cityid']) : 0);
        break;

    case 'get':
        echo $model->get(isset($_REQUEST['airportid']) ? intval($_REQUEST['airportid']) : 0);
        break;

    case 'delete':
        echo $model->delete(isset($_REQUEST['airportid']) ? intval($_REQUEST['airportid']) : 0);
        break;

    case 'filter':
        echo $model->filter(isset($_REQUEST['airportname']) ? trim($_REQUEST['airportname']) : '', isset($_REQUEST['cityid']) ? intval($_REQUEST['cityid']) : 0, isset($_REQUEST['countryid']) ? intval($_REQUEST['countryid']) : 0);
        break;

    case 'check':
        echo $model->check(isset($_REQUEST['airportid']) ? intval($_REQUEST['airportid']) : 0, isset($_REQUEST['airportname']) ? trim($_REQUEST['airportname']) : '', isset($_REQUEST['cityid']) ? intval($_REQUEST['cityid']) : 0);
        break;

    default:
        http_response_code(400);
        echo json_encode(['error' => 'Invalid action']);
}
?>
