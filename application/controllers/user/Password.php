<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Password extends MY_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('M_User');
    }

    public function index()
    {
        $this->output->set_header('Cache-Control: no-store');
        $token = $this->session->userdata('password_csrf');
        if (!is_string($token) || $token === '') {
            $token = bin2hex(random_bytes(32));
            $this->session->set_userdata('password_csrf', $token);
        }
        $data = ['page_title' => 'Ganti Password', 'password_csrf' => $token];
        $this->load->view('partial/main/header', $data);
        $this->load->view('content/user/password', $data);
    }

    public function update()
    {
        if ($this->input->method(TRUE) !== 'POST') {
            show_error('Metode request tidak diizinkan.', 405);
            return;
        }
        $expected = $this->session->userdata('password_csrf');
        $submitted = $this->input->post('password_csrf');
        if (!is_string($expected) || $expected === '' || !is_string($submitted)
            || !hash_equals($expected, $submitted)) {
            show_error('Form tidak valid. Muat ulang halaman Ganti Password.', 403);
            return;
        }
        $current = $this->input->post('current_password');
        $password = $this->input->post('new_password');
        $confirm = $this->input->post('confirm_password');
        $error = null;
        if (!is_string($current) || !is_string($password) || !is_string($confirm)
            || $current === '' || $password === '' || $confirm === '') {
            $error = 'Semua kolom password wajib diisi.';
        } elseif (strlen($password) < 8 || strlen($password) > 72) {
            $error = 'Password baru harus 8 sampai 72 byte (maksimal 72 karakter ASCII).';
        } elseif (strpos($password, "\0") !== false) {
            $error = 'Password mengandung karakter yang tidak diizinkan.';
        } elseif ($password !== $confirm) {
            $error = 'Konfirmasi password baru tidak cocok.';
        }
        $id = (int) $this->session->userdata('id');
        $user = $error === null ? $this->M_User->get_password_account($id) : null;
        if ($error === null && (!$user || !password_verify($current, $user->password))) {
            $error = 'Password saat ini tidak sesuai.';
        }
        if ($error === null && password_verify($password, $user->password)) {
            $error = 'Password baru harus berbeda dari password saat ini.';
        }
        if ($error !== null) {
            $this->session->set_flashdata('gagal', $error);
            redirect('ganti-password');
            return;
        }
        $hash = password_hash($password, PASSWORD_DEFAULT);
        if (!$hash || !$this->M_User->change_own_password($id, $user->password, $hash)) {
            $this->session->set_flashdata('gagal', 'Password gagal diperbarui. Silakan coba kembali.');
        } else {
            $this->session->unset_userdata('password_csrf');
            $this->session->sess_regenerate(true);
            $this->session->set_flashdata('success', 'Password berhasil diganti. Gunakan password baru saat login lokal berikutnya.');
        }
        redirect('ganti-password');
    }
}
