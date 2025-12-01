-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 30, 2025 lúc 05:44 PM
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
CREATE DATABASE IF NOT EXISTS `ttcn_bangiay` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ttcn_bangiay`;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admin`
--

CREATE TABLE `admin` (
  `ma_ad` int(11) NOT NULL,
  `ten_ad` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `sdt` varchar(20) DEFAULT NULL,
  `dia_chi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `admin`
--

INSERT INTO `admin` (`ma_ad`, `ten_ad`, `username`, `password`, `email`, `sdt`, `dia_chi`) VALUES
(1, 'admin_quan', 'quan', 'root', 'dh52201285@student.stu.edu.vn', '0123456789', '180 cao lo');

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

--
-- Đang đổ dữ liệu cho bảng `cart`
--

INSERT INTO `cart` (`ma_cart`, `ma_kh`, `ma_sp`, `size`, `loai_mau`, `soluong`) VALUES
(75, 3, 3, 'S', 'Trắng', 1),
(76, 3, 2, 'S', 'Xanh', 2);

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
(1, 'Sneakers'),
(2, 'Cao Gót'),
(3, 'Boot'),
(5, 'Sandal'),
(6, 'Tây'),
(8, 'Da');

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
(1, 'Trắng', 50, 1, '39'),
(2, 'Đỏ', 32, 1, '40'),
(4, 'Trắng', 60, 2, '40'),
(5, 'Đen', 40, 2, '39'),
(6, 'Xanh', 20, 2, '38'),
(7, 'Đen', 70, 3, '39'),
(8, 'Đen', 55, 3, '40'),
(9, 'Trắng', 37, 3, '38'),
(10, 'Đen', 80, 4, '39'),
(11, 'Trắng', 20, 4, '40'),
(12, 'Đen', 50, 4, '38'),
(13, 'Đỏ/Trắng', 35, 5, '39'),
(14, 'Đỏ/Trắng', 15, 5, '40'),
(15, 'Đen', 22, 5, '38'),
(16, 'Xám', 45, 6, '39'),
(17, 'Đen', 30, 6, '40'),
(18, 'Xám', 18, 6, '38'),
(19, 'Trắng/Xanh', 55, 7, '39'),
(20, 'Trắng/Đen', 42, 7, '40'),
(21, 'Trắng/Xanh', 25, 7, '38'),
(22, 'Xanh Navy', 65, 8, '39'),
(23, 'Đen', 45, 8, '40'),
(24, 'Xanh Navy', 30, 8, '38'),
(25, 'Xanh', 30, 9, '39'),
(26, 'Đen', 22, 9, '40'),
(27, 'Xanh', 10, 9, '38'),
(28, 'Đen', 90, 10, '39'),
(29, 'Đen', 70, 10, '40'),
(30, 'Xám', 50, 10, '38'),
(31, 'Xanh', 100, 11, '39'),
(32, 'Xanh', 80, 11, '40'),
(33, 'Đỏ', 60, 11, '38'),
(34, 'Trắng', 75, 12, '39'),
(35, 'Đen', 65, 12, '40'),
(36, 'Trắng', 50, 12, '38');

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

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`ma_dh`, `ma_kh`, `tongtien`, `email`, `tongsp`, `trangthai`, `phuongthuc_thanhtoan`, `ngay_dat`, `ngay_giaohang`, `sdt`, `ten_kh`, `diachi_giaohang`) VALUES
(39, 3, 4500000.00, 'oopssanboy@gmail.com', 1, 'huy', 'ttknh', '2025-11-26', '2025-11-29', 222, 'sad', 'diachi'),
(40, 3, 4500000.00, 'oopssanboy@gmail.com', 1, 'huy', 'ttknh', '2025-11-26', '2025-11-29', 222, 'sad', 'diachi'),
(41, 3, 4700000.00, 'oopssanboy@gmail.com', 2, 'daxacnhan', 'ttknh', '2025-11-26', '2025-11-29', 222, 'sad', 'diachi');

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

--
-- Đang đổ dữ liệu cho bảng `order_item`
--

INSERT INTO `order_item` (`ma_sp`, `ma_dh`, `size`, `soluong`, `giasp`, `loai_mau`) VALUES
(5, 39, 'S', 1, 4500000.00, 'Đen'),
(5, 40, 'S', 1, 4500000.00, 'Đen'),
(1, 41, 'L', 1, 2500000.00, 'Đỏ'),
(2, 41, 'S', 1, 2200000.00, 'Xanh');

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
  `ma_danhmuc` int(11) DEFAULT NULL,
  `phan_loai` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`ma_sp`, `tensp`, `motasp`, `giasp`, `ma_th`, `link_hinhanh`, `ma_danhmuc`, `phan_loai`) VALUES
(1, 'Giày Nike Air Force 1', 'Mẫu giày classic, da thật, màu trắng.', 2500000.00, 1, 'giay_1.png', 1, 'Nam'),
(2, 'Giày Adidas Superstar', 'Thiết kế mũi sò biểu tượng, 3 sọc.', 2200000.00, 2, 'giay_2.png', 1, '0'),
(3, 'Giày Converse Chuck 70', 'Bản nâng cấp của Chuck Taylor, vải canvas dày dặn.', 1800000.00, 3, 'giay_3.png', 2, 'Nữ'),
(4, 'Giày Vans Old Skool', 'Giày trượt ván với sọc jazz đặc trưng.', 1600000.00, 4, 'giay_4.png', 1, '0'),
(5, 'Giày Nike Jordan 1 High', 'Huyền thoại bóng rổ, phối màu Chicago.', 4500000.00, 1, 'giay_1.png', 2, '0'),
(6, 'Giày Adidas UltraBoost', 'Giày chạy bộ êm ái với công nghệ Boost.', 3800000.00, 2, 'giay_2.png', 2, '0'),
(7, 'Giày New Balance 550', 'Phong cách bóng rổ cổ điển đang hot trở lại.', 3100000.00, 5, 'giay_3.png', 1, '0'),
(8, 'Giày Puma Suede Classic', 'Chất liệu da lộn cao cấp, phong cách đường phố.', 1900000.00, 6, 'giay_4.png', 1, '0'),
(9, 'Giày Asics Gel-Kayano 28', 'Hỗ trợ chạy bộ tối ưu, công nghệ Gel.', 3400000.00, 7, 'giay_1.png', 2, '0'),
(10, 'Sandal Nike Canyon', 'Sandal đi phượt, trekking, đi nước thoải mái.', 1500000.00, 1, 'giay_2.png', 5, '0'),
(11, 'Dép Adidas Adilette', 'Dép quai ngang, êm ái, thích hợp đi biển.', 800000.00, 2, 'giay_3.png', 5, '0'),
(12, 'Giày Bitis Hunter X', 'Giày \"Made in Vietnam\" nhẹ, bền, đẹp.', 950000.00, 8, 'giay_4.png', 1, '0');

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
(3, 'Nguyễn Minh Khoa', 'oopssanboy@gmail.com', '222', 'ngocquan', 'root', '180 Cao lỗ'),
(4, NULL, NULL, NULL, 'thuong', 'root', NULL),
(5, NULL, NULL, NULL, 'loi', '1', NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`ma_ad`);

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
-- AUTO_INCREMENT cho bảng `admin`
--
ALTER TABLE `admin`
  MODIFY `ma_ad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `cart`
--
ALTER TABLE `cart`
  MODIFY `ma_cart` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `ma_danhmuc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `ma_dh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `ma_kh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
