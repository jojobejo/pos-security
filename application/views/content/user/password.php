<body class="hold-transition sidebar-mini">
<div class="wrapper">
    <?php $this->load->view('partial/main/navbar'); ?>
    <?php $this->load->view('partial/main/sidebar'); ?>
    <div class="content-wrapper">
        <section class="content-header"><div class="container-fluid"><h1>Ganti Password</h1></div></section>
        <section class="content"><div class="container-fluid"><div class="row"><div class="col-lg-6">
            <?php foreach (['success' => 'success', 'gagal' => 'danger'] as $key => $style): ?>
                <?php if ($message = $this->session->flashdata($key)): ?>
                    <div class="alert alert-<?= $style ?>" role="alert"><?= html_escape($message) ?></div>
                <?php endif; ?>
            <?php endforeach; ?>
            <div class="card card-primary">
                <div class="card-header"><h2 class="card-title">Password Akun Saya</h2></div>
                <form action="<?= html_escape(site_url('ganti-password/simpan')) ?>" method="post">
                    <input type="hidden" name="password_csrf" value="<?= html_escape($password_csrf) ?>">
                    <div class="card-body">
                        <p>Akun: <strong><?= html_escape($this->session->userdata('username')) ?></strong></p>
                        <p class="text-muted">Perubahan berlaku untuk login lokal POS Security. Password Portal SSO dikelola melalui Portal.</p>
                        <div class="form-group"><label for="current_password">Password saat ini</label><input type="password" class="form-control" id="current_password" name="current_password" autocomplete="current-password" required></div>
                        <div class="form-group"><label for="new_password">Password baru</label><input type="password" class="form-control" id="new_password" name="new_password" autocomplete="new-password" minlength="8" maxlength="72" aria-describedby="password-help" required><small id="password-help" class="form-text text-muted">Minimal 8 karakter, maksimal 72 byte. Gunakan password yang berbeda dari password saat ini.</small></div>
                        <div class="form-group"><label for="confirm_password">Konfirmasi password baru</label><input type="password" class="form-control" id="confirm_password" name="confirm_password" autocomplete="new-password" minlength="8" maxlength="72" required></div>
                    </div>
                    <div class="card-footer"><button type="submit" class="btn btn-primary"><i class="fas fa-save" aria-hidden="true"></i> Simpan Password</button></div>
                </form>
            </div>
        </div></div></div></section>
    </div>
</div>
<?php $this->load->view('partial/main/footer'); ?>
