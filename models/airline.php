<?php
require_once __DIR__ . '/db.php';

class AirlineModel extends db {

    // Saves the airline's name only. New airlines are created with no logo
    // (use uploadLogo()/saveLogo() afterwards to attach one); existing
    // airlines keep whatever logo they already have.
    function save($airlineid, $airlinename) {
        if ($airlineid == 0) {
            return $this->callProcedureJSON('sp_Airline_Save', [$airlineid, $airlinename, null]);
        }
        $this->callProcedure('sp_Airline_SaveDetails', [$airlineid, $airlinename]);
        return json_encode(['AirlineId' => $airlineid]);
    }

    function get($airlineid = 0) {
        return $this->callProcedureJSON('sp_Airline_Get', [$airlineid]);
    }

    function delete($airlineid) {
        $this->callProcedure('sp_Airline_Delete', [$airlineid]);
        return json_encode(['status' => 'success']);
    }

    function filter($airlinename = null) {
        return $this->callProcedureJSON('sp_Airline_Filter', [$airlinename]);
    }

    function check($airlineid, $airlinename) {
        return $this->callProcedureJSON('sp_Airline_Check', [$airlineid, $airlinename]);
    }

    function getLogo($airlineid) {
        return $this->callProcedure('sp_Airline_GetLogo', [$airlineid]);
    }

    function saveLogo($airlineid, $airlinename, $logoBinary) {
        return $this->callProcedureJSON('sp_Airline_Save', [$airlineid, $airlinename, $logoBinary]);
    }
}
?>
