<?php

namespace TwbsHelper\View\Helper\HtmlAttributes\HtmlClass\Helper;

use LogicException;

class ColumnOffsetCounterpart extends Column
{
    /**
     * Get column counter part classes.
     */
    public function getClassesFromOption(...$options): array
    {
        $column = $options[0] ?? null;
        $prefix = $options[1] ?? null;

        $this->validateOption($column);

        if ($column === 'auto') {
            return [];
        }

        if (preg_match('/^([1-9]|1[0-2])$/', (string) $column, $matches)) {
            return $this->getHtmlClassHelper()->plugin('offset')->getClassesFromOption((int) $matches[1], $prefix);
        }

        $pattern = '/^(' . implode('|', static::$allowedOptions) . ')-([1-9]|1[0-2])$/';
        if (preg_match($pattern, (string) $column, $matches)) {
            return $this->getHtmlClassHelper()->plugin('offset')->getClassesFromOption(
                $matches[1] . '-' . (12 - (int) $matches[2]),
                $prefix
            );
        }

        throw new LogicException(sprintf(
            '"%s" option is not supported',
            static::$optionName,
        ));
    }
}
