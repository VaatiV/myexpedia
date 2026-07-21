<?php
require_once __DIR__ . '/db.php';

class FlightClassModel extends db {

    function save($flightclassid, $flightid, $noofseats, $price, $currency, $bookingclassid) {
        return $this->callProcedureJSON('sp_FlightClass_Save', [$flightclassid, $flightid, $noofseats, $price, $currency, $bookingclassid]);
    }

    function get($flightclassid = 0) {
        return $this->callProcedureJSON('sp_FlightClass_Get', [$flightclassid]);
    }

    function delete($flightclassid) {
        $this->callProcedure('sp_FlightClass_Delete', [$flightclassid]);
        return json_encode(['status' => 'success']);
    }

    function filter($flightid = null, $bookingclassid = null, $pricefrom = null, $priceto = null) {
        return $this->callProcedureJSON('sp_FlightClass_Filter', [$flightid, $bookingclassid, $pricefrom, $priceto]);
    }

    function check($flightclassid, $flightid, $bookingclassid) {
        return $this->callProcedureJSON('sp_FlightClass_Check', [$flightclassid, $flightid, $bookingclassid]);
    }
}
?>
