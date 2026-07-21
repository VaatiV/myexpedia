<?php
require_once __DIR__ . '/db.php';

class PassengerDetailsModel extends db {

    function save($passengerid, $bookingclassid, $documentid, $firstname, $middlename, $lastname, $gender, $dob, $agegroupid) {
        return $this->callProcedureJSON('sp_PassengerDetails_Save', [$passengerid, $bookingclassid, $documentid, $firstname, $middlename, $lastname, $gender, $dob, $agegroupid]);
    }

    function get($passengerid = 0) {
        return $this->callProcedureJSON('sp_PassengerDetails_Get', [$passengerid]);
    }

    function delete($passengerid) {
        $this->callProcedure('sp_PassengerDetails_Delete', [$passengerid]);
        return json_encode(['status' => 'success']);
    }

    function filter($firstname = null, $lastname = null, $bookingclassid = null, $agegroupid = null, $gender = null) {
        return $this->callProcedureJSON('sp_PassengerDetails_Filter', [$firstname, $lastname, $bookingclassid, $agegroupid, $gender]);
    }

    function check($passengerid, $firstname, $lastname, $dob) {
        return $this->callProcedureJSON('sp_PassengerDetails_Check', [$passengerid, $firstname, $lastname, $dob]);
    }
}
?>
