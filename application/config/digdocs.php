  <?php
  defined('BASEPATH') or exit('No direct script access allowed');

  $config['digdocs_storage'] = getenv('DIGDOCS_STORAGE_DIR') ?: FCPATH . 'upload/digdoc';
