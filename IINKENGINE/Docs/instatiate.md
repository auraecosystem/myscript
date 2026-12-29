# Instantiate Engine

> Guide to discover iink SDK

This page shows you how to instantiate the iink runtime and configure it to fit your needs.

## Engine creation

<partial>
<template v-slot:swift="">

The iink SDK runtime is represented by an `IINKEngine` object.
This object will let you create other key objects, configure the recognition and fine-tune the SDK behavior.

</template>

The iink SDK runtime is represented by an `Engine` object.
This object will let you create other key objects, configure the recognition and fine-tune the SDK behavior.

</partial>

<partial>
<template v-slot:swift="">

Here is how to instantiate it:

</template>

<template v-slot:csharp="">

It is instantiated via the `Create()` static method of the `Engine` class:

</template>

<template v-slot:java="">

It is instantiated via the `create()` static method of the `Engine` class:

</template>

<template v-slot:cpp="">

It is instantiated via the `create()` static method of the `Engine` class:

</template>
</partial>

<partial>
<template v-slot:java="">

In java, we strongly recommend to wrap the engine creation into a singleton.

```java
import com.myscript.certificate.MyCertificate;
import com.myscript.iink.Engine;

public class IInkApplication extends Application
{
  private static Engine engine;

  public static synchronized Engine getEngine()
  {
    if (engine == null)
    {
      engine = Engine.create(MyCertificate.getBytes());
    }

    return engine;
  }
}
```

</template>

<template v-slot:swift="">

```swift
let data = Data(bytes: myCertificate.bytes, count: myCertificate.length)
guard let engine = IINKEngine(certificate: data) else {
    self.engineErrorMessage = "Invalid certificate"
    return nil
}
```

</template>

<template v-slot:cpp="">

```cpp
auto engine = Engine::create(myCertificate.bytes, myCertificate.length);
```

</template>

<template v-slot:csharp="">

```csharp
Engine engine = Engine.Create(MyScript.Certificate.MyCertificate.Bytes);
```

</template>
</partial>

<callout color="secondary">

Data provided in parameter corresponds to your [activation certificate](/docs/sdk/4.6/getting-started/setup#getting-a-certificate). Please check its validity if the engine creation
fails.

</callout>

## Configuration

A new engine **must be configured** to let iink SDK know which kind of content is to be recognized.

Being a flexible toolkit, iink SDK also comes with many configuration parameters.
While the default values make sense in most cases, it may sometimes be required to configure them to suit your needs.

### Accessing the configuration

<partial>
<template v-slot:swift="">

MyScript iink SDK configuration is an `IINKParameterSet` object that can be obtained via the `configuration` property of the `IINKEngine` object.
It can be seen as a set of key/value pairs, where values themselves can be other `IINKParameterSet` objects.

You can read the value attached to an existing key, add new (key, value) pairs or remove existing ones.
Supported value types are strings, numbers, booleans, arrays of strings, as well as other `IINKParameterSet` objects.

It is possible to attach a delegate implementing the `IINKConfigurationDelegate` protocol to a given configuration object to get notified when configuration
changes are made.

</template>

<template v-slot:csharp="">

MyScript iink SDK configuration is a `ParameterSet` object that can be obtained via the `Configuration` property of the `Engine` object.
It can be seen as a set of key/value pairs, where values themselves can be other `ParameterSet` objects.

You can read the value attached to an existing key, add new (key, value) pairs or remove existing ones.
Supported value types are strings, numbers, booleans, arrays of strings, as well as other `ParameterSet` objects.

It is possible to attach a listener implementing the `IConfigurationListener` interface to a given configuration object to get notified when configuration
changes are made.

</template>

<template v-slot:java="">

MyScript iink SDK configuration is a `ParameterSet` object that can be obtained by calling `getConfiguration()` on the engine object.
It can be seen as a set of key/value pairs, where values themselves can be other `ParameterSet` objects.

You can read the value attached to an existing key, add new (key, value) pairs or remove existing ones.
Supported value types are strings, numbers, booleans, arrays of strings, as well as other `ParameterSet` objects.

It is possible to attach a listener implementing the `IConfigurationListener` interface to a given configuration object to get notified when configuration
changes are made.

</template>

<template v-slot:cpp="">

MyScript iink SDK configuration is a `ParameterSet` object that can be obtained by calling `getConfiguration()` on the engine object.
It can be seen as a set of key/value pairs, where values themselves can be other `ParameterSet` objects.

You can read the value attached to an existing key, add new (key, value) pairs or remove existing ones.
Supported value types are strings, numbers, booleans, arrays of strings, as well as other `ParameterSet` objects.

It is possible to attach a listener implementing the `IConfigurationListener` interface to a given configuration object to get notified when configuration
changes are made.

</template>
</partial>

### Configuring the recognition

To recognize math, shapes or text in any language, the engine needs to be created and pointed to the required assets.

Assets packages consist in a set of  **configuration files** (`*.conf`) that specify required recognition parameters combined to binary files called **resources files** (`*.res`).
The resources files host everything that the engine requires for the recognition.

MyScript iink SDK default configurations should be suitable for most needs. So in most cases, you don't have to care for them.
If you need to go further, you can learn [how to modify or write your own configuration files](/docs/sdk/4.6/custom-recognition) (advanced).

<callout color="secondary">

Make sure to properly deploy these files along your application as well. A good practice is to implement [error management at editor
level](/docs/sdk/4.6/editor/editing#monitoring-changes-in-the-model) to be notified of recognition configuration error.

</callout>

### Language recognition configuration

Default language for text recognition is *en_US* english. So one of the first recognition tuning you might want to do is modifying the language.

MyScript delivers some ready to use language packs so that updating language is an easy task.
Depending on [your content type](/docs/sdk/4.6/interactivity-integration/content-types#raw-content-analyzer), you can either use:

- the [**mul_Latn** multi-language](/docs/concepts/fundamentals/ink-interpretation/content-types#language-support) resource: it is contained in the *myscript-iink-handwriting-recognition.zip* package and its *lang* value is *mul_Latn*.
- one of our latest **Chinese** text recognition resource contained in the *myscript-iink-handwriting-recognition.zip* package, by setting your *lang* value to one of the next values:
  - **zh** supports both Simplified and Traditional Chinese, the equivalent of the **zh_CN**, **zh_HK** and **zh_TW** resources, with a single combined language model.
  - **zh_Hans** supports Simplified Chinese, the equivalent of **zh_CN**.
  - **zh_Hant** supports Traditional Chinese, the equivalent of **zh_HK** and **zh_TW**.

<callout color="secondary">

These latest resources cover all the Chinese characters (Hanzi) defined in the GB18030 standard, and recognize English as a secondary language.
Therefore, when you write Chinese text mixed with English words, the recognition engine only needs one of these new resources to recognize your text.

</callout>

- a [specific language](/docs/concepts/fundamentals/ink-interpretation/content-types#language-support) resource: MyScript language names start with a two-letter language code (using the [ISO-639 standard](https://www.iso.org/iso-639-language-codes.html)),
followed by an underscore and a two-letter country code (using the [ISO-3166 standard](https://www.iso.org/iso-3166-country-codes.html)).
For example **en_US** for *US English*.

Once you have chosen your language, you can update it in a few steps:

**Step 1** Download the corresponding language pack, so in our example, select the italian language:

Packs for additional languages or content types are available on [MyScript Developer Portal](/support/recognition-assets) or from your [MyScript Partners account](https://partner.myscript.com/).

**Step 2** Install the pack in your application project:
The language pack consists in a `*.zip` archive containing  a **configuration file** (`*.conf`), and associated **resources files** (`*.res`) to be extracted in your project path.

<callout color="secondary">

Make sure to properly deploy these files as the .conf file refers to the .res files with relative paths. So take care to keep the archive folder structure when extracting the files

</callout>

**Step 3** Modify the engine configuration language in you application code:

- Set the value of the `configuration-manager.search-path` key to the folder(s) containing your language configuration file(s) (*.conf).
- Set the value of the `lang` key to match your language

For instance, set `it_IT` for the Italian language, as corresponding resources are described in `it_IT.conf`:

<partial>
<template v-slot:java="">

```java
import com.myscript.iink.Configuration;
import com.myscript.iink.Engine;
import java.io.File;

...
Engine engine = IInkApplication.getEngine();

// configure recognition
Configuration conf = engine.getConfiguration();
conf.setStringArray("configuration-manager.search-path", new String[] { "zip://" + getPackageCodePath() + "!/assets/conf" });
conf.setString("lang", "it_IT");
```

</template>

<template v-slot:swift="">

```swift
var configuration = engine.configuration;
let configurationPath = Bundle.main.bundlePath.appending("/recognition-assets/conf")

// Tells the engine where to load the recognition assets from.
configuration.set(stringArray: [configurationPath], forKey: "configuration-manager.search-path")

configuration.set(string: "it_IT", forKey: "lang")
```

</template>

<template v-slot:cpp="">

```cpp
#include "iink/Configuration.h"

auto configuration = engine->getConfiguration();
configuration->setStringArray("configuration-manager.search-path", { "/path/to/configuration/files" });
configuration->setString("lang", "it_IT");
```

</template>

<template v-slot:csharp="">

```csharp
// Get the configuration
var configuration = engine.Configuration;

// Set the recognition resources path
string[] folders = new string[2];
folders[0] = "/path/to/configuration/files";
folders[1] = "/path/to/more/configuration/files";
configuration.SetStringArray("configuration-manager.search-path", folders);

// Set the language
configuration.SetString("lang", "it_IT");
```

</template>
</partial>

<callout color="secondary">

When using [Recognizers](/docs/sdk/4.6/recognizer/recognizers#text-recognizer), the language configuration key should be prefixed by `recognizer`.

</callout>

### Content-specific configuration

MyScript iink SDK comes with many configuration options. Some are general, like the ability to choose the location of the [temporary folder](/docs/sdk/4.6/interactivity/storage#temporary-folder)
to store work data on the file system, and some depend on the type of content you manipulate. For instance, it is possible to activate or deactivate the solver
for math equations.

The full list of supported configuration options can be found [in the dedicated section](/docs/sdk/4.6/reference/configuration).

### Editor-level and Recognizer-level configuration

Engine-level configuration corresponds to the default, global configuration.
It is possible to override configuration values at [editor-level](/docs/sdk/4.6/editor/editing#editor-level-configuration) or at [recognizer-level](/docs/sdk/4.6/recognizer/recognizers#recognizer-level-versus-engine-level-configuration) which is useful if you manage several parts or recognizers with different configurations.

Injecting configuration at the editor level is also very convenient when working with a "Raw Content" content type, because this content type is flexible and allows specific behaviors according to its editor configuration:

- The chinese_languages.json is configured with the **zh** `lang` and the **chinese** `raw-content.configuration.math.name` to recognize a mix of text, shapes and math that contains Chinese characters [with our latest analyzer and engine](/docs/sdk/4.6/interactivity-integration/content-types#raw-content-analyzer), including the [symbolic math solver](/docs/sdk/4.6/interactivity/math-features#math-symbolic-solver).

<code-collapse>

```json [chinese_languages.json]
{
  "lang": "zh",
  "raw-content": {
    "configuration": {
      "analyzer": {
        "bundle": "raw-content2",
        "name": "standard"
      },
      "math": {
        "bundle": "math2",
        "name": "chinese"
      }
    },
    "classification": {
      "types": [ "text", "shape", "math", "drawing" ]
    },
    "recognition": {
      "types": [ "text", "shape", "math" ]
    },
    "convert": {
      "shape-on-hold": true
    },
    "shape": {
      "snap-axis": [ ]
    },
    "eraser": {
      "erase-policy": "content",
      "dynamic-radius": true
    },
    "auto-connection": false,
    "edge": {
      "policy": [ ]
    },
    "interactive-blocks": {
      "auto-classified": [ "text", "math", "shape" ],
      "feedback": [ "text", "math" ],
      "feedback-hints": [ "text", "math" ]
    },
    "pen": {
      "gestures": [ "scratch-out", "strike-through" ]
    },
    "line-pattern": "grid",
    "guides": {
      "show": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ],
      "snap": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ]
    }
  },
  "convert": {
    "convert-on-double-tap": true
  },
  "math": {
    "solver": {
      "type": "symbolic",
      "options": "algebraic",
      "numerical-computation": [ "at-right-of-equal-sign", "at-question-mark" ],
      "enable-syntactic-correction": false,
      "display-implicit-multiply": false,
      "auto-variable-management": {
        "enable": true,
        "scoping-policy": "closest"
      }
    }
  }
}
```

</code-collapse>

- The latin_languages.json is configured with the **mul_Latn** `lang` to recognize a mix of Latin languages [with our latest analyzer and engine](/docs/sdk/4.6/interactivity-integration/content-types#raw-content-analyzer), including the [symbolic math solver](/docs/sdk/4.6/interactivity/math-features#math-symbolic-solver).

<code-collapse>

```json [latin_languages.json]
{
  "lang": "mul_Latn",
  "raw-content": {
    "configuration": {
      "analyzer": {
        "bundle": "raw-content2",
        "name": "standard"
      },
      "math": {
        "bundle": "math2",
        "name": "standard"
      }
    },
    "classification": {
      "types": [ "text", "shape", "math", "drawing" ]
    },
    "recognition": {
      "types": [ "text", "shape", "math" ]
    },
    "convert": {
      "shape-on-hold": true
    },
    "shape": {
      "snap-axis": [ ]
    },
    "eraser": {
      "erase-policy": "content",
      "dynamic-radius": true
    },
    "auto-connection": false,
    "edge": {
      "policy": [ ]
    },
    "interactive-blocks": {
      "auto-classified": [ "text", "math", "shape" ],
      "feedback": [ "text", "math" ],
      "feedback-hints": [ "text", "math" ]
    },
    "pen": {
      "gestures": [ "scratch-out", "strike-through" ]
    },
    "line-pattern": "grid",
    "guides": {
      "show": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ],
      "snap": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ]
    }
  },
  "convert": {
    "convert-on-double-tap": true
  },
  "math": {
    "solver": {
      "type": "symbolic",
      "options": "algebraic",
      "numerical-computation": [ "at-right-of-equal-sign", "at-question-mark" ],
      "enable-syntactic-correction": false,
      "display-implicit-multiply": false,
      "auto-variable-management": {
        "enable": true,
        "scoping-policy": "closest"
      }
    }
  }
}
```

</code-collapse>

- This text_math_shape.json is intended to take advantage of interactivity [with our latest analyzer and engine](/docs/sdk/4.6/interactivity-integration/content-types#raw-content-analyzer), including the [symbolic math solver](/docs/sdk/4.6/interactivity/math-features#math-symbolic-solver).
As it does contain any `lang` value, it uses the default `en_US` for text recognition.

<code-collapse>

```json [text_math_shape.json]
{
  "raw-content": {
    "configuration": {
      "analyzer": {
        "bundle": "raw-content2",
        "name": "standard"
      },
      "math": {
        "bundle": "math2",
        "name": "standard"
      }
    },
    "classification": {
      "types": [ "text", "shape", "math", "drawing" ]
    },
    "recognition": {
      "types": [ "text", "shape", "math" ]
    },
    "convert": {
      "shape-on-hold": true
    },
    "shape": {
      "snap-axis": [ ]
    },
    "eraser": {
      "erase-policy": "content",
      "dynamic-radius": true
    },
    "auto-connection": false,
    "edge": {
      "policy": [ ]
    },
    "interactive-blocks": {
      "auto-classified": [ "text", "math", "shape" ],
      "feedback": [ "text", "math" ],
      "feedback-hints": [ "text", "math" ]
    },
    "pen": {
      "gestures": [ "scratch-out", "strike-through" ]
    },
    "line-pattern": "grid",
    "guides": {
      "show": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ],
      "snap": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ]
    }
  },
  "convert": {
    "convert-on-double-tap": true
  },
  "math": {
    "solver": {
      "type": "symbolic",
      "options": "algebraic",
      "numerical-computation": [ "at-right-of-equal-sign", "at-question-mark" ],
      "enable-syntactic-correction": false,
      "display-implicit-multiply": false,
      "auto-variable-management": {
        "enable": true,
        "scoping-policy": "closest"
      }
    }
  }
}
```

</code-collapse>

- This interactivity.json can be used to have interactivity [with our legacy analyzer and engine](/docs/sdk/4.6/interactivity-integration/content-types#raw-content-analyzer).
As it does contain any `lang` value, it uses the default `en_US` for text recognition.

<code-collapse>

```json [interactivity.json]
{
  "diagram": {
    "configuration": {
      "analyzer": {
        "bundle": "raw-content",
        "name": "text-block"
      }
    }
  },
  "raw-content": {
    "configuration": {
      "analyzer": {
        "bundle": "raw-content",
        "name": "text-block"
      },
      "math": {
        "bundle": "math",
        "name": "standard"
      }
    },
    "classification": {
      "types": [ "text", "drawing" ]
    },
    "recognition": {
      "types": [ "text", "math" ]
    },
    "convert": {
      "shape-on-hold": true
    },
    "shape": {
      "snap-axis": [ "triangle", "rectangle", "rhombus", "parallelogram", "ellipse" ]
    },
    "eraser": {
      "erase-policy": "content",
      "dynamic-radius": true
    },
    "auto-connection": true,
    "interactive-blocks": {
      "feedback": [ "math" ]
    },
    "pen": {
      "gestures": [ "underline", "scratch-out", "strike-through" ]
    },
    "line-pattern": "grid",
    "guides": {
      "show": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ],
      "snap": [ "alignment", "text", "square", "square-inside", "image-aspect-ratio", "rotation" ]
    }
  }
}
```

</code-collapse>

- While this drawing.json configuration illustrates how to do some drawing without any [classification](/docs/concepts/fundamentals/ink-interpretation/ink-classification) or [recognition](/docs/concepts/fundamentals/ink-interpretation/content-types).

<code-collapse>

```json [drawing.json]
{
  "raw-content": {
    "line-pattern": "none",
    "recognition": {
      "types": [ ]
    },
    "classification": {
      "types": [ ]
    },
    "convert": {
      "shape-on-hold": false
    },
    "shape": {
      "snap-axis": [ ]
    },
    "interactive-blocks": {
      "auto-classified": [ ]
    },
    "eraser": {
      "erase-policy": "precise",
      "dynamic-radius": true
    },
    "auto-connection": false,
    "guides": {
      "show": [ ],
      "snap": [ ]
    },
    "pen": {
      "gestures": [ ]
    },
    "rotation": [ "image" ]
  }
}
```

</code-collapse>

<callout color="secondary">

For recognizer-level configuration, refer to the [Recognizers](/docs/sdk/4.6/recognizer/recognizers#recognizer-level-versus-engine-level-configuration) user guide.

</callout>

To avoid any side effects when injecting a configuration JSON, it is recommended that you first reset the configuration to its defaults:

<partial>
<template v-slot:java="">

```java
// retrieve Editor current configuration
Configuration conf = editor.getConfiguration();
// Resets this configuration to its default values.
conf.reset()
// Injects the content of a JSON into this configuration.
conf.inject(myconfigurationJSON)
```

</template>

<template v-slot:swift="">

```swift
// retrieve editor current configuration
let conf: IINKConfiguration = editor.configuration
// resets this configuration to its default values.
try? conf.reset()
// Injects the content of a JSON into this configuration.
try? conf.inject(myconfigurationJSON)
```

</template>

<template v-slot:cpp="">

```cpp
#include "iink/Configuration.h"

// retrieve Editor current configuration
auto conf = editor->getConfiguration();
// Resets this configuration to its default values.
conf->reset()
// Injects the content of a JSON into this configuration.
conf->inject(myconfigurationJSON)
```

</template>

<template v-slot:csharp="">

```csharp
// Get the configuration
var conf = editor.Configuration;
// Resets this configuration to its default values.
conf.Reset();
// Injects the content of a JSON string into this configuration.
conf.Inject(myconfigurationJSON);
```

</template>
</partial>

<callout color="secondary">

To restore your part configuration after reopening its package, you can save it in its [metadata](/docs/sdk/4.6/interactivity/storage#metadata).

</callout>
