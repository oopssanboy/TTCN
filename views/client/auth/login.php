<?php
if (!isset($_SESSION)) session_start();
require_once __DIR__ . '/../../../autoload.php';


$user = $_POST['user']??'';
$pass = $_POST['pass']??'';


    $DB = new DB();
    $sql = "select * from users where username = ? and password = ?";
    $data = $DB->select($sql, [$user, $pass]);
    
if($data != null){
    $_SESSION['user_login']=$user;
    $_SESSION['user_info']=$data;
    

    
    header('location:../../../index.php');
    exit;
}

    $sql = "select * from admin where username = ? and password = ?";
    $data = $DB->select($sql, [$user, $pass]);
    
   if($data != null){
    $_SESSION['admin_login']=$user;
    $_SESSION['admin_info']=$data;
    header('location:../../admin/index.php');
    exit;
}
 header('location:login.html');
?>