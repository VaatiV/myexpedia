<?php
require_once __DIR__ . '/db.php';

class FlightBookingModel extends db {

    function save($flightbookingid, $flightid, $bookingdate, $paymentmethodid, $bookingtypeid, $agegroupid, $passengerid) {
        return $this->callProcedureJSON('sp_FlightBooking_Save', [$flightbookingid, $flightid, $bookingdate, $paymentmethodid, $bookingtypeid, $agegroupid, $passengerid]);
    }

    function get($flightbookingid = 0) {
        return $this->callProcedureJSON('sp_FlightBooking_Get', [$flightbookingid]);
    }

    function delete($flightbookingid) {
        $this->callProcedure('sp_FlightBooking_Delete', [$flightbookingid]);
        return json_encode(['status' => 'success']);
    }

    function filter($flightid = null, $passengerid = null, $bookingtypeid = null, $paymentmethodid = null, $datefrom = null, $dateto = null) {
        return $this->callProcedureJSON('sp_FlightBooking_Filter', [$flightid, $passengerid, $bookingtypeid, $paymentmethodid, $datefrom, $dateto]);
    }

    function check($flightbookingid, $flightid, $passengerid) {
        return $this->callProcedureJSON('sp_FlightBooking_Check', [$flightbookingid, $flightid, $passengerid]);
    }
}
?>
