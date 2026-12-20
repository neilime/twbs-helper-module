<?php

namespace TestSuite\Documentation\Generator\UsagePage;

use Documentation\Generator\Configuration;
use Documentation\Generator\FileSystem\File;
use Documentation\Generator\UsagePage\UsagePagesGenerator;
use Documentation\Test\Config;
use LogicException;
use PHPUnit\Framework\TestCase;
use RuntimeException;

class UsagePagesGeneratorTest extends TestCase
{
    public function testGenerateThrowsAnErrorWhenUsageDirPathDoesNotExist(): void
    {
        $configuration = new Configuration('/missing', '/missing/tests', 'x.x', 2, $this->createStub(File::class));
        $generator = new UsagePagesGenerator($configuration, []);

        $this->expectException(LogicException::class);
        $this->expectExceptionMessage('Usage dir path "/missing/website/docs/usage" does not exist');

        $generator->generate();
    }

    public function testGenerationFailureIdentifiesTheSectionAndPreservesTheCause(): void
    {
        $cause = new RuntimeException('Cannot read the page');
        $file = $this->createStub(File::class);
        $file->method('dirExists')->willReturn(true);
        $file->method('fileExists')->willThrowException($cause);
        $root = dirname(__DIR__, 5);
        $configuration = new Configuration($root, $root . '/tests', 'x.x', 2, $file);
        $generator = new UsagePagesGenerator($configuration, [Config::fromArray(['title' => 'Forms'])]);

        try {
            $generator->generate();
            self::fail('Expected page generation to fail');
        } catch (LogicException $exception) {
            self::assertStringContainsString('"Forms"', $exception->getMessage());
            self::assertSame($cause, $exception->getPrevious());
        }
    }
}
