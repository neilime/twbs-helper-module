<?php

namespace TestSuite\TwbsHelper;

use PHPUnit\Framework\TestCase;
use TwbsHelper\Module;

class ModuleTest extends TestCase
{
    public function testConfiguredViewHelpersAreLoadable(): void
    {
        $module = new Module();

        $helpers = $module->getConfig()['view_helpers']['invokables'];

        $this->assertNotEmpty($helpers);
        foreach ($helpers as $alias => $class) {
            $this->assertTrue(class_exists($class), "View helper '$alias' references missing class $class.");
        }
    }
}
