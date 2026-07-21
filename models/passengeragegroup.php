<?php
require_once __DIR__ . '/db.php';

class PassengerAgeGroupModel extends db {

    function save($groupid, $groupname) {
        return $this->callProcedureJSON('sp_PassengerAgeGroup_Save', [$groupid, $groupname]);
    }

    function get($groupid = 0) {
        return $this->callProcedureJSON('sp_PassengerAgeGroup_Get', [$groupid]);
    }

    function delete($groupid) {
        $this->callProcedure('sp_PassengerAgeGroup_Delete', [$groupid]);
        return json_encode(['status' => 'success']);
    }

    function filter($groupname = null) {
        return $this->callProcedureJSON('sp_PassengerAgeGroup_Filter', [$groupname]);
    }

    function check($groupid, $groupname) {
        return $this->callProcedureJSON('sp_PassengerAgeGroup_Check', [$groupid, $groupname]);
    }
}
?>
