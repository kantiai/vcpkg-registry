# Kanti AI registry for vcpkg

**Give a C or C++ program a voice with vcpkg.** `kanti-tts` is a small English text to speech (TTS) library that works offline, with the voice inside.

[![Type a sentence and hear it made in your browser](https://raw.githubusercontent.com/kantiai/kanti-tts/main/assets/card.png)](https://kantiai.com/?utm_source=vcpkg&utm_medium=listing)

[Hear it at kantiai.com](https://kantiai.com/?utm_source=vcpkg&utm_medium=listing) · [The library](https://github.com/kantiai/kanti-tts-c) · [A voice of your own](https://kantiai.com/for-products/)

1. In your project folder, next to `vcpkg.json`, put this in `vcpkg-configuration.json`:

```json
{
  "default-registry": {
    "kind": "git",
    "repository": "https://github.com/microsoft/vcpkg",
    "baseline": "THE COMMIT YOU USE"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/kantiai/vcpkg-registry",
      "baseline": "ec33b795f26cfbe17adaa7f8c23f8301c8153972",
      "packages": ["kanti-tts"]
    }
  ]
}
```

`vcpkg new --application` fills in the first baseline for you.

2. Run `vcpkg add port kanti-tts`.

3. In `CMakeLists.txt`:

```cmake
find_package(Kanti CONFIG REQUIRED)
target_link_libraries(app PRIVATE Kanti::kanti)
```

Then `#include <kanti.hpp>` and call `kanti::wav_to_file("Your coffee is ready.", "coffee.wav");`

Tested on Windows (Visual Studio), Linux and macOS.
