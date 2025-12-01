<?php
class Giay extends DB{
    public function getAll(){
        $sql="select * from product order by ma_sp desc";
        return $this->select($sql);
    }
    public function getByid($id)
    {
        $sql="select * from product where ma_sp = $id";
        return $this->select($sql);
    }
    public function getAll_bycartegory($ma_danhmuc){
        $sql="select * from product where ma_danhmuc=$ma_danhmuc";
        return $this->select($sql);
    }
    public function getAll_by_phanloai($phan_loai){
        $sql="select * from product where phan_loai = '" . $phan_loai . "'";
        return $this->select($sql);
    }
    public function getAll_dacdiem_byid($id)
    {
        $sql="select * from product join dacdiem_sp on product.ma_sp = dacdiem_sp.ma_sp where product.ma_sp = $id order by size asc";
        return $this->select($sql);
    }
     // Phần của K 
public function loc_san_pham($ma_danhmuc, $phan_loai, $sap_xep, $brand, $size, $mau_sac, $keyword) {
     $sql = "SELECT DISTINCT p.* FROM product p "; 
    
    if (!empty($size) || !empty($mau_sac)) {
        $sql .= " JOIN dacdiem_sp d ON p.ma_sp = d.ma_sp ";
    }
    
    $sql .= " WHERE 1=1";
    $params = []; // Mảng chứa tham số

    // 2. Nếu đang xem theo danh mục
    if (!empty($ma_danhmuc)) {
        $sql .= " AND p.ma_danhmuc = ?"; 
        $params[] = $ma_danhmuc;
    }

    // 3. Nếu đang xem theo phân loại
    if (!empty($phan_loai)) {
        $sql .= " AND p.phan_loai = ?"; 
        $params[] = $phan_loai;
    }

    if (!empty($brand)) {
        if (!is_array($brand)) {
            $brand = [$brand]; 
        }
        
        // Kỹ thuật tạo dấu hỏi chấm động (?,?,?)
        $placeholders = implode(',', array_fill(0, count($brand), '?'));
        
        // Câu lệnh IN
        $sql .= " AND p.ma_th IN ($placeholders)";
        
        // Nối mảng brand vào danh sách tham số
        foreach ($brand as $id_hang) {
            $params[] = $id_hang;
        }
    }
    // 4. Nhập ô tìm kiếm   
    if (!empty($keyword)) {
        $sql .= " AND p.tensp LIKE ?"; 
        $params[] = "%" . $keyword . "%";
    }


    // 5. Xử lý sắp xếp
    if ($sap_xep == 'gia_tang') {
        $sql .= " ORDER BY p.giasp ASC";
    } elseif ($sap_xep == 'gia_giam') {
        $sql .= " ORDER BY p.giasp DESC";
    } else {
        $sql .= " ORDER BY p.ma_sp DESC"; 
    }

    return $this->select($sql, $params);
}
}
?>