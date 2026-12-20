<?php

namespace TestSuite\Documentation\Test;

use Documentation\Test\ConfigsLoader;
use LogicException;
use PHPUnit\Framework\TestCase;

class ConfigsLoaderTest extends TestCase
{
    public function testDiscoversAllDocumentationSectionsInSidebarOrder(): void
    {
        $loader = new ConfigsLoader(__DIR__ . '/../Tests');

        $sections = $loader->loadDocumentationTestConfigs();

        self::assertSame(['Layout', 'Content', 'Forms', 'Components'], array_column($sections, 'title'));
        self::assertSame([1, 2, 3, 4], array_column($sections, 'position'));
    }

    public function testFailedIncludeIdentifiesTheConfigurationFile(): void
    {
        $directory = __DIR__ . '/fixtures/failed-include';
        $loader = new ConfigsLoader($directory);

        $this->expectException(LogicException::class);
        $this->expectExceptionMessage('including documentation test config file "' . $directory . '/forms.php"');

        $loader->loadDocumentationTestConfigs();
    }
}
