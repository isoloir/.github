# Isoloir README template

Copy the block below into a project's `README.md`. Replace the double braces and their contents.
Use the directory name of the repository for `{{slug}}` and put its 1920 × 456 banner in
[`profile/banners/`](../profile/banners/). Write the French pronunciation in IPA without the surrounding slashes.

````markdown
<h1 align="center">
  <img src="https://raw.githubusercontent.com/Isoloir/.github/main/profile/banners/{{slug}}.png" width="100%" alt="{{name}}">
</h1>

**{{name}}** <samp>/{{ipa}}/</samp> · French for *{{meaning}}*

{{Describe what someone can do with the app, on which devices and with which service or hardware.}}

{{Show how one native Apple feature improves that experience and what the user controls.}}

[Try the demo](#try-the-demo) · [Privacy](#where-your-data-goes) · [Build from source](#build-from-source)

## Try the demo

{{Give the shortest path to a first result. Say what works offline and what needs a connection.}}

## {{A task the app helps with}}

{{Describe a real workflow using the names of controls as they appear in the app.}}

## Where your data goes

{{Explain what stays on the device, which servers receive requests and what happens if someone opts out.}}

Read the [privacy policy](AppStore/privacy.md#{{slug}}--privacy-policy).

## Build from source

{{List the Xcode version, target platforms, dependencies and any required sibling repositories.}}

```sh
{{Add a working build command from the root of the repository.}}
```

## License and credits

{{name}} is licensed under the [GNU Affero General Public License, version 3 only](LICENSE) (`AGPL-3.0-only`).

{{Credit bundled media, libraries and other third-party work under their own terms.}}

---

[Isoloir](https://github.com/Isoloir) · {{number}} · {{category}} · [Manifeste](https://github.com/Isoloir/.github#readme)
````

For a library, use a setup example in place of the demo and link directly to the API guide and tests.
Use the toolkit's role in place of the app number and category. Keep project-specific sections and credits.
Check the license, links and commands before publishing.

See [Platine](https://github.com/Isoloir/platine#readme) for an app and
[Coulisse](https://github.com/Isoloir/coulisse#readme) for a shared SwiftUI package.
