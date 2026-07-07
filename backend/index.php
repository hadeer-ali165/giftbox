<?php

/**
 * Fallback entry when the host does not allow changing the document root.
 * Prefer pointing the vhost/subfolder directly to /public instead.
 */
require __DIR__.'/public/index.php';
