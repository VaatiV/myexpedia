<?php
require_once __DIR__ . '/db.php';

class CountryModel extends db {

    function save($countryid, $countryname) {
        return $this->callProcedureJSON('sp_Country_Save', [$countryid, $countryname]);
    }

    function get($countryid = 0) {
        return $this->callProcedureJSON('sp_Country_Get', [$countryid]);
    }

    function delete($countryid) {
        $this->callProcedure('sp_Country_Delete', [$countryid]);
        return json_encode(['status' => 'success']);
    }

    function filter($countryname = null) {
        return $this->callProcedureJSON('sp_Country_Filter', [$countryname]);
    }

    function check($countryid, $countryname) {
        return $this->callProcedureJSON('sp_Country_Check', [$countryid, $countryname]);
    }
}
?>
