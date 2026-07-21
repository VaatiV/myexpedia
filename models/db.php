<?php
session_start();

class db {

    // servername, databasename, username, password, characterset
    private $servername;
    private $databasename;
    private $username;
    private $password;
    private $charset;
    public $userid;

    // PDO - PHP Database Object
    function __construct(){
        $this->userid = isset($_SESSION['userid']) ? $_SESSION['userid'] : 1;
    }

    // connect to the database
    function connect(){
        $this->servername   = "localhost";
        $this->databasename = "expediaflightbooking";
        $this->username      = "root";
        $this->password      = "";
        $this->charset        = "utf8mb4";

        try{
            $dsn = "mysql:host=" . $this->servername . ";dbname=" . $this->databasename . ";charset=" . $this->charset;
            $pdo = new PDO($dsn, $this->username, $this->password);
            $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            return $pdo;
        }catch(PDOException $e){
            http_response_code(500);
            echo json_encode(["error" => "Connection failed: " . $e->getMessage()]);
            exit;
        }
    }

    // run a raw SQL statement (kept for any ad-hoc query needs)
    function getData($sql){
        return $this->connect()->query($sql);
    }

    function getJSON($sql){
        $rst = $this->getData($sql);
        return json_encode($rst->fetchAll(PDO::FETCH_ASSOC));
    }

    // Call a stored procedure with positional parameters and
    // return the result set as a PHP array (assoc rows).
    function callProcedure($procName, $params = []){
        $pdo = $this->connect();
        $placeholders = implode(',', array_fill(0, count($params), '?'));
        $stmt = $pdo->prepare("CALL {$procName}({$placeholders})");
        $stmt->execute($params);

        $rows = [];
        try {
            $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
        } catch (PDOException $e) {
            // Some procedures (e.g. Delete) return no result set - that's fine.
            $rows = [];
        }

        // Flush any additional result sets so the connection can be reused safely.
        while ($stmt->nextRowset()) {
            // no-op, just draining
        }

        return $rows;
    }

    // Call a stored procedure and get the result back as a JSON string,
    // ready to be echoed straight to the browser.
    function callProcedureJSON($procName, $params = []){
        return json_encode($this->callProcedure($procName, $params));
    }
}

function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ@!$&#?%(){}[]:*_';
    $charactersLength = strlen($characters);
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, $charactersLength - 1)];
    }
    return $randomString;
}
?>
