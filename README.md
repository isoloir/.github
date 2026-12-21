<p align="center">
  <a href="https://github.com/Isoloir"><img src="profile/banner.png" width="100%" alt="Isoloir"></a>
</p>

<h1 align="center">Manifeste</h1>

<p align="center">
  <em lang="fr">Le code est public. Vos choix restent privés.</em><br>
  <em>The code is public. Your choices stay private.</em>
</p>

In French, an *isoloir* is a voting booth. Anyone can see how it works.
Only you know how you voted.

We build open-source apps for Apple devices with that same idea in mind.
A film player needs to remember where you stopped. We don’t need to know what you watched.
You can use every app without an Isoloir account. We build them without ads or behavioral analytics.

## The collection

- **01 · [Platine](https://github.com/Isoloir/platine)** — Play music from your DroppedNeedle server. When you listen together on Apple TV, choose whose listening history gets updated.
- **02 · [Projecteur](https://github.com/Isoloir/projecteur)** — Start a film on your iPad and pick it up on Apple TV. Your Jellyfin server remembers the position for each viewer in the session.
- **03 · [Sillage](https://github.com/Isoloir/sillage)** — Bring a ride or a dive straight to your iPhone over Bluetooth. Keep your logbook offline or choose to save workouts to Apple Health.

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

## License

The original work in this repository is licensed under the
[GNU Affero General Public License, version 3 only](LICENSE) (`AGPL-3.0-only`).
Third-party material retains its original terms.
