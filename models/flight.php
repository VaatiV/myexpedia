<?php
require_once __DIR__ . '/db.php';

class FlightModel extends db {

    function save($flightid, $departureairportid, $arrivalairportid, $departurecityid, $destinationcityid, $airlineid, $departuretime, $arrivaltime, $duration, $totalseats) {
        return $this->callProcedureJSON('sp_Flight_Save', [$flightid, $departureairportid, $arrivalairportid, $departurecityid, $destinationcityid, $airlineid, $departuretime, $arrivaltime, $duration, $totalseats]);
    }

    function get($flightid = 0) {
        return $this->callProcedureJSON('sp_Flight_Get', [$flightid]);
    }

    function delete($flightid) {
        $this->callProcedure('sp_Flight_Delete', [$flightid]);
        return json_encode(['status' => 'success']);
    }

    function filter($departurecityid = null, $destinationcityid = null, $airlineid = null, $departureairportid = null, $arrivalairportid = null) {
        return $this->callProcedureJSON('sp_Flight_Filter', [$departurecityid, $destinationcityid, $airlineid, $departureairportid, $arrivalairportid]);
    }

    function check($flightid, $departureairportid, $arrivalairportid, $airlineid, $departuretime) {
        return $this->callProcedureJSON('sp_Flight_Check', [$flightid, $departureairportid, $arrivalairportid, $airlineid, $departuretime]);
    }
}
?>
