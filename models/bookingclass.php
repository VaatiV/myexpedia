<?php
require_once __DIR__ . '/db.php';

class BookingClassModel extends db {

    function save($classid, $classname) {
        return $this->callProcedureJSON('sp_BookingClass_Save', [$classid, $classname]);
    }

    function get($classid = 0) {
        return $this->callProcedureJSON('sp_BookingClass_Get', [$classid]);
    }

    function delete($classid) {
        $this->callProcedure('sp_BookingClass_Delete', [$classid]);
        return json_encode(['status' => 'success']);
    }

    function filter($classname = null) {
        return $this->callProcedureJSON('sp_BookingClass_Filter', [$classname]);
    }

    function check($classid, $classname) {
        return $this->callProcedureJSON('sp_BookingClass_Check', [$classid, $classname]);
    }
}
?>
