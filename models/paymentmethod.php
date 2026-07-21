<?php
require_once __DIR__ . '/db.php';

class PaymentMethodModel extends db {

    function save($methodid, $methodname) {
        return $this->callProcedureJSON('sp_PaymentMethod_Save', [$methodid, $methodname]);
    }

    function get($methodid = 0) {
        return $this->callProcedureJSON('sp_PaymentMethod_Get', [$methodid]);
    }

    function delete($methodid) {
        $this->callProcedure('sp_PaymentMethod_Delete', [$methodid]);
        return json_encode(['status' => 'success']);
    }

    function filter($methodname = null) {
        return $this->callProcedureJSON('sp_PaymentMethod_Filter', [$methodname]);
    }

    function check($methodid, $methodname) {
        return $this->callProcedureJSON('sp_PaymentMethod_Check', [$methodid, $methodname]);
    }
}
?>
