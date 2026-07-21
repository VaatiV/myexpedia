<?php
require_once __DIR__ . '/db.php';

class TravelDocumentsModel extends db {

    function save($documentid, $documentname, $documentexpiry) {
        return $this->callProcedureJSON('sp_TravelDocuments_Save', [$documentid, $documentname, $documentexpiry]);
    }

    function get($documentid = 0) {
        return $this->callProcedureJSON('sp_TravelDocuments_Get', [$documentid]);
    }

    function delete($documentid) {
        $this->callProcedure('sp_TravelDocuments_Delete', [$documentid]);
        return json_encode(['status' => 'success']);
    }

    function filter($documentname = null, $expiryfrom = null, $expiryto = null) {
        return $this->callProcedureJSON('sp_TravelDocuments_Filter', [$documentname, $expiryfrom, $expiryto]);
    }

    function check($documentid, $documentname) {
        return $this->callProcedureJSON('sp_TravelDocuments_Check', [$documentid, $documentname]);
    }
}
?>
