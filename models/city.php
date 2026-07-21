<?php
require_once __DIR__ . '/db.php';

class CityModel extends db {

    function save($cityid, $cityname, $countryid) {
        return $this->callProcedureJSON('sp_City_Save', [$cityid, $cityname, $countryid]);
    }

    function get($cityid = 0) {
        return $this->callProcedureJSON('sp_City_Get', [$cityid]);
    }

    function delete($cityid) {
        $this->callProcedure('sp_City_Delete', [$cityid]);
        return json_encode(['status' => 'success']);
    }

    function filter($cityname = null, $countryid = null) {
        return $this->callProcedureJSON('sp_City_Filter', [$cityname, $countryid]);
    }

    function check($cityid, $cityname, $countryid) {
        return $this->callProcedureJSON('sp_City_Check', [$cityid, $cityname, $countryid]);
    }
}
?>
