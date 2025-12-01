<?php
class User extends DB{
    public function get_user_byid($id){
        $sql="select * from users where ma_kh = $id";
        return $this->select($sql);
    }
}
?>