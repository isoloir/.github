# isoloir README template

Copy the block below into a project's `README.md`. Replace the double braces and their contents.
Write `{{name}}` in lowercase throughout the README and on the banner. Keep the exact case of file paths and build commands.
Use the directory name of the repository for `{{slug}}` and put its 1920 × 456 banner in
[`profile/banners/`](../profile/banners/). Write the French pronunciation in IPA without the surrounding slashes.

````markdown
<h1 align="center">
  <img src="https://raw.githubusercontent.com/isoloir/.github/main/profile/banners/{{slug}}.png" width="100%" alt="{{name}}">
</h1>

<p align="center">
  <strong>{{name}}</strong> <samp>/{{ipa}}/</samp> · French for <em>{{meaning}}</em>
</p>

{{Describe what someone can do with the app, on which devices and with which service or hardware.}}

{{Show how one native Apple feature improves that experience and what the user controls.}}

[Demo](#try-the-demo) · [Privacy](#where-your-data-goes) · [Build from source](#build-from-source)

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

{{Include any project-specific notes on build targets, signing or debugging here.}}

## License and credits

{{name}} is licensed under the [GNU Affero General Public License, version 3 only](LICENSE) (`AGPL-3.0-only`).

{{Credit bundled media, libraries and other third-party work under their own terms.}}

---

<p align="center">
  <a href="https://github.com/isoloir">isoloir</a> &nbsp;·&nbsp; {{category}} &nbsp;·&nbsp;
  <a href="https://github.com/isoloir/.github#readme">Manifeste</a>
</p>
````

For a library, use a setup example in place of the demo and link directly to the API guide and tests.
Use the toolkit's role in place of the app category. Keep project-specific sections and credits.
Check the license, links and commands before publishing.

See [platine](https://github.com/isoloir/platine#readme) for an app and
[coulisse](https://github.com/isoloir/coulisse#readme) for a shared SwiftUI package.
