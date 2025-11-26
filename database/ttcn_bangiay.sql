-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 17, 2025 lúc 07:54 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ttcn_bangiay`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admin`
--

CREATE TABLE `admin` (
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `admin`
--

INSERT INTO `admin` (`username`, `password`, `email`, `phone`) VALUES
('quan', 'root', '', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brand`
--

CREATE TABLE `brand` (
  `ma_th` int(11) NOT NULL,
  `tenth` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `brand`
--

INSERT INTO `brand` (`ma_th`, `tenth`) VALUES
(1, 'Nike'),
(2, 'Adidas'),
(3, 'Converse'),
(4, 'Vans'),
(5, 'New Balance'),
(6, 'Puma'),
(7, 'Asics'),
(8, 'Bitis');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart`
--

CREATE TABLE `cart` (
  `ma_cart` int(11) NOT NULL,
  `ma_kh` int(11) DEFAULT NULL,
  `ma_sp` int(11) DEFAULT NULL,
  `size` varchar(11) DEFAULT NULL,
  `loai_mau` varchar(255) DEFAULT NULL,
  `soluong` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `ma_danhmuc` int(11) NOT NULL,
  `ten_danhmuc` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`ma_danhmuc`, `ten_danhmuc`) VALUES
(1, 'Giày Sneakers'),
(2, 'Giày Nam'),
(3, 'Giày Nữ'),
(4, 'Giày Da'),
(5, 'Sandal'),
(6, 'Giày Tây');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `dacdiem_sp`
--

CREATE TABLE `dacdiem_sp` (
  `ma_dacdiem` int(11) NOT NULL,
  `loai_mau` varchar(255) DEFAULT NULL,
  `soluong_tonkho` int(11) DEFAULT NULL,
  `ma_sp` int(11) DEFAULT NULL,
  `size` varchar(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `dacdiem_sp`
--

INSERT INTO `dacdiem_sp` (`ma_dacdiem`, `loai_mau`, `soluong_tonkho`, `ma_sp`, `size`) VALUES
(1, 'Trắng', 50, 1, 'M'),
(2, 'Đỏ', 30, 1, 'L'),
(4, 'Trắng', 60, 2, 'L'),
(5, 'Đen', 40, 2, 'M'),
(6, 'Xanh', 25, 2, 'S'),
(7, 'Đen', 70, 3, 'M'),
(8, 'Đen', 55, 3, 'L'),
(9, 'Trắng', 40, 3, 'S'),
(10, 'Đen', 80, 4, 'M'),
(11, 'Trắng', 20, 4, 'L'),
(12, 'Đen', 50, 4, 'S'),
(13, 'Đỏ/Trắng', 35, 5, 'M'),
(14, 'Đỏ/Trắng', 15, 5, 'L'),
(15, 'Đen', 20, 5, 'S'),
(16, 'Xám', 45, 6, 'M'),
(17, 'Đen', 30, 6, 'L'),
(18, 'Xám', 18, 6, 'S'),
(19, 'Trắng/Xanh', 55, 7, 'M'),
(20, 'Trắng/Đen', 42, 7, 'L'),
(21, 'Trắng/Xanh', 25, 7, 'S'),
(22, 'Xanh Navy', 65, 8, 'M'),
(23, 'Đen', 45, 8, 'L'),
(24, 'Xanh Navy', 30, 8, 'S'),
(25, 'Xanh', 30, 9, 'M'),
(26, 'Đen', 22, 9, 'L'),
(27, 'Xanh', 10, 9, 'S'),
(28, 'Đen', 90, 10, 'M'),
(29, 'Đen', 70, 10, 'L'),
(30, 'Xám', 50, 10, 'S'),
(31, 'Xanh', 100, 11, 'M'),
(32, 'Xanh', 80, 11, 'L'),
(33, 'Đỏ', 60, 11, 'S'),
(34, 'Trắng', 75, 12, 'M'),
(35, 'Đen', 65, 12, 'L'),
(36, 'Trắng', 50, 12, 'S');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `ma_dh` int(11) NOT NULL,
  `ma_kh` int(11) DEFAULT NULL,
  `tongtien` decimal(18,2) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `tongsp` int(11) DEFAULT NULL,
  `trangthai` varchar(255) DEFAULT NULL,
  `phuongthuc_thanhtoan` varchar(255) DEFAULT NULL,
  `ngay_dat` date DEFAULT NULL,
  `ngay_giaohang` date DEFAULT NULL,
  `sdt` int(11) NOT NULL,
  `ten_kh` varchar(255) NOT NULL,
  `diachi_giaohang` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_item`
--

CREATE TABLE `order_item` (
  `ma_sp` int(11) DEFAULT NULL,
  `ma_dh` int(11) DEFAULT NULL,
  `size` varchar(11) DEFAULT NULL,
  `soluong` int(11) DEFAULT NULL,
  `giasp` decimal(18,2) DEFAULT NULL,
  `loai_mau` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `ma_sp` int(11) NOT NULL,
  `tensp` varchar(255) DEFAULT NULL,
  `motasp` varchar(1000) DEFAULT NULL,
  `giasp` decimal(18,2) DEFAULT NULL,
  `ma_th` int(11) DEFAULT NULL,
  `link_hinhanh` varchar(255) DEFAULT NULL,
  `ma_danhmuc` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`ma_sp`, `tensp`, `motasp`, `giasp`, `ma_th`, `link_hinhanh`, `ma_danhmuc`) VALUES
(1, 'Giày Nike Air Force 1', 'Mẫu giày classic, da thật, màu trắng.', 2500000.00, 1, 'giay_1.png', 1),
(2, 'Giày Adidas Superstar', 'Thiết kế mũi sò biểu tượng, 3 sọc.', 2200000.00, 2, 'giay_2.png', 1),
(3, 'Giày Converse Chuck 70', 'Bản nâng cấp của Chuck Taylor, vải canvas dày dặn.', 1800000.00, 3, 'giay_3.png', 2),
(4, 'Giày Vans Old Skool', 'Giày trượt ván với sọc jazz đặc trưng.', 1600000.00, 4, 'giay_4.png', 1),
(5, 'Giày Nike Jordan 1 High', 'Huyền thoại bóng rổ, phối màu Chicago.', 4500000.00, 1, 'giay_1.png', 2),
(6, 'Giày Adidas UltraBoost', 'Giày chạy bộ êm ái với công nghệ Boost.', 3800000.00, 2, 'giay_2.png', 2),
(7, 'Giày New Balance 550', 'Phong cách bóng rổ cổ điển đang hot trở lại.', 3100000.00, 5, 'giay_3.png', 1),
(8, 'Giày Puma Suede Classic', 'Chất liệu da lộn cao cấp, phong cách đường phố.', 1900000.00, 6, 'giay_4.png', 1),
(9, 'Giày Asics Gel-Kayano 28', 'Hỗ trợ chạy bộ tối ưu, công nghệ Gel.', 3400000.00, 7, 'giay_1.png', 2),
(10, 'Sandal Nike Canyon', 'Sandal đi phượt, trekking, đi nước thoải mái.', 1500000.00, 1, 'giay_2.png', 5),
(11, 'Dép Adidas Adilette', 'Dép quai ngang, êm ái, thích hợp đi biển.', 800000.00, 2, 'giay_3.png', 5),
(12, 'Giày Bitis Hunter X', 'Giày \"Made in Vietnam\" nhẹ, bền, đẹp.', 950000.00, 8, 'giay_4.png', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `ma_kh` int(11) NOT NULL,
  `ten_kh` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `sdt` varchar(20) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `dia_chi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`ma_kh`, `ten_kh`, `email`, `sdt`, `username`, `password`, `dia_chi`) VALUES
(3, 'Huỳnh Ngọc Quân', 'oopssanboy@gmail.com', '0356789231', 'quan', 'root', '154/33 Âu Dương Lân, Phường 4, Quận 8, Tp HCM'),
(4, NULL, NULL, NULL, 'thuong', 'root', NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`ma_th`);

--
-- Chỉ mục cho bảng `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`ma_cart`),
  ADD KEY `ma_kh` (`ma_kh`),
  ADD KEY `ma_sp` (`ma_sp`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`ma_danhmuc`);

--
-- Chỉ mục cho bảng `dacdiem_sp`
--
ALTER TABLE `dacdiem_sp`
  ADD PRIMARY KEY (`ma_dacdiem`),
  ADD KEY `ma_sp` (`ma_sp`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`ma_dh`),
  ADD KEY `ma_kh` (`ma_kh`);

--
-- Chỉ mục cho bảng `order_item`
--
ALTER TABLE `order_item`
  ADD KEY `ma_sp` (`ma_sp`),
  ADD KEY `ma_dh` (`ma_dh`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`ma_sp`),
  ADD KEY `ma_th` (`ma_th`),
  ADD KEY `ma_danhmuc` (`ma_danhmuc`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ma_kh`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `cart`
--
ALTER TABLE `cart`
  MODIFY `ma_cart` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `ma_dh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `ma_kh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`ma_kh`) REFERENCES `users` (`ma_kh`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`ma_sp`) REFERENCES `product` (`ma_sp`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `dacdiem_sp`
--
ALTER TABLE `dacdiem_sp`
  ADD CONSTRAINT `dacdiem_sp_ibfk_1` FOREIGN KEY (`ma_sp`) REFERENCES `product` (`ma_sp`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`ma_kh`) REFERENCES `users` (`ma_kh`);

--
-- Các ràng buộc cho bảng `order_item`
--
ALTER TABLE `order_item`
  ADD CONSTRAINT `order_item_ibfk_1` FOREIGN KEY (`ma_sp`) REFERENCES `product` (`ma_sp`),
  ADD CONSTRAINT `order_item_ibfk_2` FOREIGN KEY (`ma_dh`) REFERENCES `orders` (`ma_dh`);

--
-- Các ràng buộc cho bảng `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`ma_th`) REFERENCES `brand` (`ma_th`),
  ADD CONSTRAINT `product_ibfk_2` FOREIGN KEY (`ma_danhmuc`) REFERENCES `category` (`ma_danhmuc`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
