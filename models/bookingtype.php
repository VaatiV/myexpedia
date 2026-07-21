<?php
require_once __DIR__ . '/db.php';

class BookingTypeModel extends db {

    function save($typeid, $typename) {
        return $this->callProcedureJSON('sp_BookingType_Save', [$typeid, $typename]);
    }

    function get($typeid = 0) {
        return $this->callProcedureJSON('sp_BookingType_Get', [$typeid]);
    }

    function delete($typeid) {
        $this->callProcedure('sp_BookingType_Delete', [$typeid]);
        return json_encode(['status' => 'success']);
    }

    function filter($typename = null) {
        return $this->callProcedureJSON('sp_BookingType_Filter', [$typename]);
    }

    function check($typeid, $typename) {
        return $this->callProcedureJSON('sp_BookingType_Check', [$typeid, $typename]);
    }
}
?>
