<?php
defined('BASEPATH') or exit('No direct script access allowed');


class M_User extends CI_Model
{
    public function get_password_account($id)
    {
        return $this->db->select('id, password')->where('id', (int) $id)
            ->get('hrdga_user')->row();
    }

    public function change_own_password($id, $previousHash, $newHash)
    {
        // Compare-and-update prevents overwriting a concurrent password reset.
        $updated = $this->db->where('id', (int) $id)->where('password', $previousHash)
            ->update('hrdga_user', ['password' => $newHash]);
        return $updated && $this->db->affected_rows() === 1;
    }

    public function getAll()
    {
        return $this->db->select('id, nama_user, username, departemen, akses_lv')
            ->order_by('nama_user', 'ASC')->get('hrdga_user')->result();
    }

    public function username_exists($username, $exceptId)
    {
        return $this->db->where('username', $username)->where('id !=', (int) $exceptId)
            ->count_all_results('hrdga_user') > 0;
    }

    public function update_profile($id, $data)
    {
        $this->db->where('id', (int) $id)->update('hrdga_user', $data);
        $error = $this->db->error();
        if (!empty($error['code'])) {
            return false;
        }
        return $this->db->where('id', (int) $id)->count_all_results('hrdga_user') === 1;
    }

    public function addUser($data)
    {
        return $this->db->insert('hrdga_user', $data);
    }

    public function editUser($iduser, $data)
    {
        $this->db->where('id', $iduser);
        return $this->db->update('hrdga_user', $data);
    }

    public function deleteUser($iduser)
    {
        $this->db->where('id', $iduser);
        return $this->db->delete('hrdga_user');
    }
    function kduser()
    {
        $cd = $this->db->query("SELECT MAX(RIGHT(kode_user,4)) AS kd_max FROM hrdga_user WHERE DATE(create_at)=CURDATE()");
        $kd = "";
        if ($cd->num_rows() > 0) {
            foreach ($cd->result() as $k) {
                $tmp = ((int)$k->kd_max) + 1;
                $kd = sprintf("%04s", $tmp);
            }
        } else {
            $kd = "0001";
        }
        date_default_timezone_set('Asia/Jakarta');
        return 'KIU' . date('dmy') . $kd;
    }
}
