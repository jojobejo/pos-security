<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Pos_session
{
    private $CI;

    public function __construct()
    {
        $this->CI =& get_instance();
    }

    public function is_authenticated()
    {
        return $this->CI->session->userdata('status') === 'is_login'
            && (int) $this->CI->session->userdata('id') > 0
            && trim((string) $this->CI->session->userdata('username')) !== ''
            && in_array((string) $this->CI->session->userdata('akses_lv'), ['1', '2', '3', '4', '5'], true);
    }

    public function require_authenticated()
    {
        if ($this->is_authenticated()) {
            return;
        }

        $accept = (string) $this->CI->input->server('HTTP_ACCEPT');
        if ($this->CI->input->is_ajax_request() || stripos($accept, 'application/json') !== false) {
            $this->CI->output->set_header('Cache-Control: no-store')
                ->set_status_header(401)->set_content_type('application/json', 'utf-8')
                ->set_output(json_encode([
                    'success' => false, 'error' => 'unauthenticated',
                    'message' => 'Sesi login telah berakhir. Silakan login kembali.',
                ]))->_display();
            exit;
        }

        $this->CI->session->set_flashdata('gagal', 'Silakan login terlebih dahulu.');
        redirect('Auth');
        exit;
    }
}
