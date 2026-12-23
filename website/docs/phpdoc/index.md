---
sidebar_position: 999
title: "API (PHPDoc)"
---

This is an automatically generated documentation for **Documentation**.

## Namespaces

### \Documentation\Generator

#### Classes

| Class                                                                                    | Description |
|------------------------------------------------------------------------------------------|-------------|
| `BootstrapVersionResolver` |             |
| `Configuration`                       |             |
| `HomePageGenerator`               |             |

### \Documentation\Generator\FileSystem

#### Interfaces

| Interface                                                   | Description |
|-------------------------------------------------------------|-------------|
| `File` |             |

### \Documentation\Generator\FileSystem\Local

#### Classes

| Class                                                             | Description |
|-------------------------------------------------------------------|-------------|
| `File` |             |

### \Documentation\Generator\UsagePage

#### Classes

| Class                                                                                          | Description |
|------------------------------------------------------------------------------------------------|-------------|
| `PagePathInfo`                     |             |
| `UsagePageFileGenerator` |             |
| `UsagePageGenerator`         |             |
| `UsagePagesGenerator`       |             |

### \Documentation\Generator\UsagePage\Prettifier

#### Classes

| Class                                                                                   | Description |
|-----------------------------------------------------------------------------------------|-------------|
| `PhpPrettifier` |             |

### \Documentation\Generator\UsagePage\Printer

#### Classes

| Class                                                                                    | Description |
|------------------------------------------------------------------------------------------|-------------|
| `AbstractPrinter` |             |
| `CodePrinter`         |             |
| `HeadPrinter`         |             |
| `TitlePrinter`       |             |
| `UrlPrinter`           |             |

### \Documentation\Test

#### Classes

| Class                                                             | Description |
|-------------------------------------------------------------------|-------------|
| `Config`                   |             |
| `ConfigsLoader`     |             |
| `SnapshotService` |             |

### \Documentation\Test\Snapshots\Drivers

#### Classes

| Class                                                                                   | Description             |
|-----------------------------------------------------------------------------------------|-------------------------|
| `ComparisonFailure` |                         |
| `HtmlDriver`               |                         |
| `Unified`                     | Unified diff generator. |

### \TwbsHelper

#### Classes

| Class                                                   | Description                                          |
|---------------------------------------------------------|------------------------------------------------------|
| `ConfigProvider` | The configuration provider for the TwbsHelper module |
| `Module`                 |                                                      |

### \TwbsHelper\Form\View

#### Traits

| Trait                                                                     | Description |
|---------------------------------------------------------------------------|-------------|
| `ElementHelperTrait` |             |

### \TwbsHelper\Form\View\Helper

#### Classes

| Class                                                                          | Description       |
|--------------------------------------------------------------------------------|-------------------|
| `Form`                           |                   |
| `FormAddOn`                 |                   |
| `FormButton`               |                   |
| `FormCheckbox`           |                   |
| `FormCollection`       | FormCollection    |
| `FormElement`             |                   |
| `FormElementErrors` | FormElementErrors |
| `FormEmail`                 |                   |
| `FormFile`                   |                   |
| `FormInput`                 |                   |
| `FormLabel`                 |                   |
| `FormMultiCheckbox` |                   |
| `FormPassword`           |                   |
| `FormRadio`                 |                   |
| `FormRange`                 |                   |
| `FormRow`                     |                   |
| `FormRowElement`       |                   |
| `FormRows`                   |                   |
| `FormSearch`               |                   |
| `FormSelect`               |                   |
| `FormText`                   |                   |
| `FormTextarea`           |                   |

#### Traits

| Trait                                                                            | Description |
|----------------------------------------------------------------------------------|-------------|
| `MultiCheckboxTrait` |             |

### \TwbsHelper\Form\View\Helper\Factory

#### Classes

| Class                                                                                                | Description |
|------------------------------------------------------------------------------------------------------|-------------|
| `FormModuleOptionsFactory` |             |

### \TwbsHelper\Navigation\Page

#### Classes

| Class                                                               | Description |
|---------------------------------------------------------------------|-------------|
| `DropdownPage` |             |

### \TwbsHelper\Options

#### Classes

| Class                                                         | Description                                      |
|---------------------------------------------------------------|--------------------------------------------------|
| `ModuleOptions` | ModuleOptions
Hold options for TwbsHelper module |

### \TwbsHelper\Options\Factory

#### Classes

| Class                                                                               | Description |
|-------------------------------------------------------------------------------------|-------------|
| `ModuleOptionsFactory` |             |

### \TwbsHelper\View

#### Classes

| Class                                                                              | Description                                                                                |
|------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------|
| `HtmlAttributesSet`                 | Class for storing and processing HTML tag attributes.                                      |
| `HtmlClassAttributeSet`         | Class for storing and processing HTML class attribute.                                     |
| `HtmlStyleAttributeSet`         | Class for storing and processing HTML style attribute.                                     |
| `OriginalHtmlAttributesSet` | Exact copy of \Laminas\View\HtmlAttributesSet final class, in order to allow extending it. |

### \TwbsHelper\View\Helper

#### Classes

| Class                                                                                 | Description                                             |
|---------------------------------------------------------------------------------------|---------------------------------------------------------|
| `Abbreviation`                       | Helper for rendering abbreviations                      |
| `AbstractGroup`                     | Abstract helper for group rendering                     |
| `AbstractGroupWithHelper` | Abstract helper for group rendering                     |
| `AbstractHtmlElement`         |                                                         |
| `Accordion`                             | Helper for Accordion                                    |
| `Alert`                                     | Helper for rendering alerts                             |
| `Badge`                                     | Helper for rendering badges                             |
| `Blockquote`                           | Helper for rendering blockquotes                        |
| `ButtonGroup`                         | ButtonGroup                                             |
| `ButtonToolbar`                     |                                                         |
| `Card`                                       | Helper for rendering cards                              |
| `CardColumns`                         | Helper for card columns                                 |
| `CardDeck`                               | Helper for card deck                                    |
| `CardGrid`                               | Helper for card grid                                    |
| `CardGroup`                             | Helper for card group                                   |
| `Carousel`                               | Helper for rendering carousels                          |
| `Collapse`                               | Helper for Collapse                                     |
| `Container`                             | Helper for rendering containers                         |
| `DescriptionList`                 | Helper for ordered and unordered lists                  |
| `Dropdown`                               |                                                         |
| `Figure`                                   | Helper for rendering figures                            |
| `Grid`                                       | Helper for grid                                         |
| `GridColumn`                           | Generates a grid 'column' element                       |
| `GridRow`                                 | Helper for grid row                                     |
| `HtmlAttributes`                   | Helper for creating HtmlAttributesSet objects           |
| `HtmlElement`                         |                                                         |
| `HtmlList`                               | Helper for numbered and unnumbered lists                |
| `Image`                                     | Helper for rendering images                             |
| `Lead`                                       | Helper for rendering leads (Make a paragraph stand out) |
| `ListGroup`                             | Helper for ordered and unordered lists                  |
| `Modal`                                     | Helper for rendering modal objects                      |
| `Offcanvas`                             | Helper for rendering offcanvas                          |
| `PaginationControl`             | Helper for rendering pagination                         |
| `Placeholder`                         | Helper for rendering placeholders                       |
| `ProgressBar`                         | Helper for rendering progress bar                       |
| `ProgressBarGroup`               | Helper for rendering multiple progress bar              |
| `Spinner`                                 | Helper for rendering spinner                            |
| `Table`                                     | Helper for rendering tables                             |
| `Toast`                                     | Helper for rendering toast                              |
| `ToastStack`                           | Helper for stacking toasts                              |

### \TwbsHelper\View\Helper\HtmlAttributes

#### Classes

| Class                                                                    | Description                        |
|--------------------------------------------------------------------------|------------------------------------|
| `HtmlClass` | Helper for rendering abbreviations |

### \TwbsHelper\View\Helper\HtmlAttributes\HtmlClass

#### Classes

| Class                                                                                                  | Description                                                    |
|--------------------------------------------------------------------------------------------------------|----------------------------------------------------------------|
| `HelperPluginManager` | Plugin manager implementation for HTML class attribute helpers |

### \TwbsHelper\View\Helper\HtmlAttributes\HtmlClass\Helper

#### Classes

| Class                                                                                                                 | Description |
|-----------------------------------------------------------------------------------------------------------------------|-------------|
| `AbstractHelper`                   |             |
| `Align`                                     |             |
| `Column`                                   |             |
| `ColumnCounterpart`             |             |
| `ColumnOffsetCounterpart` |             |
| `Gutter`                                   |             |
| `JustifyContent`                   |             |
| `Offset`                                   |             |
| `Size`                                       |             |
| `Spacing`                                 |             |
| `Variant`                                 |             |

#### Interfaces

| Interface                                                                                             | Description |
|-------------------------------------------------------------------------------------------------------|-------------|
| `HelperInterface` |             |

### \TwbsHelper\View\Helper\Navigation

#### Classes

| Class                                                                    | Description                        |
|--------------------------------------------------------------------------|------------------------------------|
| `Breadcrumbs` | Helper for rendering breadcrumbs   |
| `Menu`               | Helper for rendering abbreviations |
| `Navbar`           | Helper for rendering navbar        |
