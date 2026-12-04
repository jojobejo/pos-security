<?php
defined('BASEPATH') or exit('No direct script access allowed');

/** Session guard shared by POS modules. Module-specific permissions still apply. */
class MY_Controller extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->library('Pos_session');
        $this->pos_session->require_authenticated();
    }
}
