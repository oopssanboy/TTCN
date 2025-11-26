<?php
    require_once __DIR__ . '/../../../autoload.php';
        if (!isset($_SESSION)) session_start();
         

    if(isset($_GET['ma_danhmuc']) && isset($_GET['method'])){
        $ma_danhmuc = $_GET['ma_danhmuc'];
        $data = new Category();
        $category_detail = $data->getByid_dm($ma_danhmuc);
        $c = $category_detail[0]['ten_danhmuc'];
        $product = new Giay();
        $list_product = $product->getAll_bycartegory($_GET['ma_danhmuc']);
    }else if(isset($_GET['phan_loai'])){
        $ma_danhmuc = $_GET['ma_danhmuc'];
        $phan_loai = new Giay();
        $data = new Category();
        $category_detail = $data->getByid_dm($ma_danhmuc);
        $c = $_GET['phan_loai'];
        $list_product = $phan_loai->getAll_by_phanloai($_GET['phan_loai']);
    }
    ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cartegory</title>
    <link rel="stylesheet" href="/views/client/css/header.css">
    <link rel="stylesheet" href="/views/client/css/cartegory.css">

</head>
<body>
    <?php include_once '../header/header.php'; ?>
    <div class="cartegory">
        <div class="container">
            <div class="cartegory_top row">
                <p><a href="../../../index.php">Trang chủ</a></p> <span>&#10230;</span> <p><a href="cartegory.php?ma_danhmuc=<?php echo $ma_danhmuc ?>"><?php echo $c; ?></a></p>
            </div>
        </div>
        <div class="container">
            <div class="row">
                <div class="cartegory_left">
                    <ul>
                        <li class="cartegory_left_li"><a href="/views/client/cartegory/cartegory.php?phan_loai=Nữ&ma_danhmuc=<?php echo $ma_danhmuc ?>">NỮ</a>
                            <ul>
                                <li><a href="">HÀNG MỚI VỀ</a></li>
                                <li><a href="">GIÀY SNEAKERS NỮ</a></li>
                                <li><a href="">GIÀY SANDAL NỮ</a></li>
                                <li><a href="">HOT TREND</a></li>
                            </ul>    
                        </li>
                        <li class="cartegory_left_li"><a href="/views/client/cartegory/cartegory.php?phan_loai=Nam&ma_danhmuc=<?php echo $ma_danhmuc ?>">NAM</a>
                            <ul>
                                <li><a href="">HÀNG MỚI VỀ</a></li>
                                <li><a href="">GIÀY SNEAKERS NAM</a></li>
                                <li><a href="">GIÀY SANDAL NAM</a></li>
                                <li><a href="">GIÀY TÂY</a></li>
                                <li><a href="">GIÀY DA</a></li>
                                <li><a href="">HOT TREND</a></li>
                            </ul>  
                        </li>
                        <li class="cartegory_left_li"><a href="">SNEAKERS</a></li>
                        <li class="cartegory_left_li"><a href="">BỘ SƯU TẬP</a></li>
                    </ul>
                </div>
                <div class="cartegory_right row">
                    <div class="cartegory_right_top_item">
                        <p>Giày <?php echo $c; ?> Mới Về</p>
                    </div>
                    <div class="cartegory_right_top_item">
                        <button><span>Bộ lọc</span></button>
                    </div>
                    <div class="cartegory_right_top_item">
                        <select name="" id="">
                            <option value="">Sắp xếp</option>
                            <option value="">Giá cao đến thấp</option>
                            <option value="">Giá thấp đến cao</option>
                        </select>
                    </div>
                     <div class="cartegory_right_content row">
                        <?php
            
        ?>
        <div class="cartegory_right_content row">
            <?php
                if (count($list_product) > 0):
                    foreach ($list_product as $sp){
            ?>
                        <div class="cartegory_right_content_item">
                            <a href="/views/client/product/product.php?id=<?php echo $sp['ma_sp']; ?>">
                                <img src="/images/<?php echo $sp['link_hinhanh']; ?>" alt="">
                                <h1><?php echo $sp['tensp']; ?></h1>
                                <p><?php echo $sp['giasp']; ?><sup>đ</sup></p>
                            </a>
                        </div>
            <?php
                    }
                else:
            ?>
                    <p style="text-align: center; width: 100%;">Không có sản phẩm nào để hiển thị.</p>
            <?php
            endif; 
            ?>
        </div> 
        </div>
                <div class="cartegory_right_bottom row">
                    <div class="cartegory_right_bottom_item">
                        <p>Hiễn thị 2 <span>|</span> 4 Sản phẩm </p>
                    </div>
                    <div class="cartegory_right_bottom_item">
                        <p><span>&#171;</span> 1 2 3 4 5 <span>&#187;</span> Trang cuối</p>
                    </div>
                </div>
                
            </div> 
        </div>
               
        </div>
    </div>
    <?php include_once '../footer/footer.php'; ?>
</body>
</html>