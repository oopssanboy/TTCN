<?php
if (!isset($_SESSION)) session_start();
require_once __DIR__ . '/../../../autoload.php';

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>THANH TOAN</title>
    <style>
        .qr{
            display:flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            margin: 100px 0;
        }
        .qr img{
            width: 20%;
            height: 20%;
        }
    </style>
</head>
<body>
    <?php include_once '../header/header.php'; ?>
    <div class="qr">
        <h1>Chuyển khoản ngân hàng</h1>
        <img src="/images/qr.jpg" alt="">
        <form method="POST" action="/controler/giohangcontroler.php?action=dathanhtoan">
            <button type="submit">Xác nhận thanh toán</button>
        </form>
    </div>
    <?php include_once '../footer/footer.php'; ?>
</body>
</html>