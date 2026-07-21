<?php
require_once __DIR__ . '/db.php';

class AirportModel extends db {

    function save($airportid, $airportname, $cityid) {
        return $this->callProcedureJSON('sp_Airport_Save', [$airportid, $airportname, $cityid]);
    }

    function get($airportid = 0) {
        return $this->callProcedureJSON('sp_Airport_Get', [$airportid]);
    }

    function delete($airportid) {
        $this->callProcedure('sp_Airport_Delete', [$airportid]);
        return json_encode(['status' => 'success']);
    }

    function filter($airportname = null, $cityid = null, $countryid = null) {
        return $this->callProcedureJSON('sp_Airport_Filter', [$airportname, $cityid, $countryid]);
    }

    function check($airportid, $airportname, $cityid) {
        return $this->callProcedureJSON('sp_Airport_Check', [$airportid, $airportname, $cityid]);
    }
}
?>
