<p align="center">
  <a href="https://github.com/Isoloir"><img src="profile/banner.png" width="100%" alt="Isoloir"></a>
</p>

# Manifeste

**Isoloir** <samp>/i.zɔ.lwaʁ/</samp> is French for *voting booth*. Anyone can inspect the booth.
Only you know how you voted. That’s the idea behind our apps. The code is public.
Your choices stay private.

## Native to the Apple ecosystem. Private by design.

You can start a film on your iPad and finish it on Apple TV. Your Jellyfin server needs
to remember where you stopped. We don’t need to know what you watched.

We build open-source apps for iPhone, iPad, Mac and Apple TV. You can use them without
an Isoloir account. Our apps contain no ads or behavioral analytics.

## The collection

- **01 · [Platine](https://github.com/Isoloir/platine)** — Play music from your DroppedNeedle server. When you listen together on Apple TV, choose whose listening history gets updated.
- **02 · [Projecteur](https://github.com/Isoloir/projecteur)** — Stream your Jellyfin library over AirPlay or download a film for the train. When you watch together, each viewer keeps their own place.
- **03 · [Sillage](https://github.com/Isoloir/sillage)** — Bring a ride or a dive straight to your iPhone over Bluetooth. Your logbook works offline. You can also save workouts to Apple Health.

[Coulisse](https://github.com/Isoloir/coulisse) is the SwiftUI toolkit behind Platine and Projecteur.
It gives both apps a common way to handle profiles, parental controls and playback.

## Three questions for every feature

**Can it work on your device?** A dive log can travel a few centimetres from a dive computer
to a phone. We want that to be the entire trip unless you decide to share it.

**Who receives a request, and why?** Streaming needs a server. Even a small detail such as a
movie poster can involve a third party. Projecteur can fetch artwork from TMDB and trailer
thumbnails from YouTube. Our demos can fetch media from GitHub. We want those connections
to be easy to find and understand.

**What happens if you decline?** Optional services should stay optional. You can watch your
Jellyfin library without connecting Seerr and sync a ride in Sillage without connecting Strava.

## Check our work

Read the privacy notes for [Platine](https://github.com/Isoloir/platine/blob/main/AppStore/privacy.md#platine--privacy-policy),
[Projecteur](https://github.com/Isoloir/projecteur/blob/main/AppStore/privacy.md#projecteur--privacy-policy)
and [Sillage](https://github.com/Isoloir/sillage/blob/main/AppStore/privacy.md#sillage--privacy-policy).
Each project includes its source and build instructions. If the code and the explanation disagree,
please open an issue in the relevant repository. Leave out personal logs, server addresses and tokens.

## Repository resources

New projects can start with the [Isoloir README template](templates/README.md).
The [SwiftUI artwork](artwork/isoloir/Isoloir.swift) generates the profile banner and avatar.

## License

The original work in this repository is licensed under the
[GNU Affero General Public License, version 3 only](LICENSE) (`AGPL-3.0-only`).
Third-party material retains its original terms.
