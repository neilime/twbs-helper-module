<?php

declare(strict_types=1);

require_once __DIR__ . '/transformPhpdocForDocusaurus.php';

$docsDir = dirname(__DIR__) . '/website/docs/phpdoc';
if (!is_dir($docsDir)) {
    fwrite(STDERR, "Directory not found: {$docsDir}\n");
    exit(1);
}

[$changed, $scanned] = transformDirectory($docsDir);
[$renamed, $linksUpdated] = renameHomeToIndexAndUpdateLinks($docsDir);

fwrite(
    STDOUT,
    "[transform-phpdoc] Mode=WRITE Scanned={$scanned} Changed={$changed} Renamed={$renamed} "
        . "LinksUpdated={$linksUpdated} Dir={$docsDir}\n"
);
