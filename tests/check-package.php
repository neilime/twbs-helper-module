<?php

use TwbsHelper\Module;

// Run from the isolated Composer consumer, using the installed package's entry point.
require getenv('PACKAGE_INSTALL_PATH') . '/Module.php';
require getcwd() . '/vendor/autoload.php';

$module = new Module();
$config = $module->getConfig();
if (empty($config['view_helpers']) || empty($config['view_manager']['template_map'])) {
    throw new RuntimeException('The installed module must include its configuration and templates.');
}

foreach ($config['view_manager']['template_map'] as $template) {
    if (!is_file($template)) {
        throw new RuntimeException("Missing packaged template '$template'.");
    }
}
