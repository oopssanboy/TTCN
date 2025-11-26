<?php

require_once __DIR__ . '/config/config.php';
spl_autoload_register(function ($class) {
    $path = __DIR__. '/model/' . $class . '.class.php';
    if (file_exists($path)) {
        require_once $path;
    }
});
?>