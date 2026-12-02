# OpenTickly for Mac

A free, independent macOS client for [OpenTickly](https://github.com/CorrectRoadH/OpenTickly). Start a timer from a compact window, glance at the elapsed time in your menu bar or Dock, and pick up a previous task with one click. Entries sync to your own OpenTickly installation.

<p>
  <img src="docs/screenshots/tracker.png" width="420" alt="Running timer in the Studio workspace above personal time entries grouped by day">
</p>

## Features

- Connect to your own OpenTickly instance with a custom URL and API token.
- Start and stop timers with a task description.
- Resume any previous entry with one click.
- Switch workspaces, select a project, and add tags.
- Mark entries as billable or non-billable.
- See elapsed time in the macOS menu bar and Dock.
- Review your entries by day, with daily totals and automatic sync.

## Install on macOS

[Download OpenTickly for macOS (.dmg)](https://github.com/flowdee/opentickly-app/releases/latest/download/OpenTickly-macOS.dmg). Open the disk image and drag OpenTickly to Applications.

## Connect your account

1. In the OpenTickly web app, open **Profile → API Token** and copy your token.
2. Open the Mac app, enter the HTTPS URL of your OpenTickly installation and paste the token into **API key**.
3. Click **Connect**. The app saves your connection in the macOS Keychain.

The interface follows your Mac’s preferred language and supports English and German. You can also choose a language in **Settings**.

## Mac updates

Choose **OpenTickly → Check for Updates…** to check GitHub for a newer build. Use **Automatically Check for Updates** in the same menu to turn periodic checks on or off. Published updates are verified with [Sparkle](https://sparkle-project.org/) before installation.

## Run from source

On a Mac with Xcode and Flutter installed, use a Flutter SDK that includes Dart 3.13.4 or a compatible newer 3.x version.

```sh
git clone https://github.com/flowdee/opentickly-app.git
cd opentickly-app
flutter pub get
flutter run -d macos
```

The Xcode project uses fdmedia’s development team for signing. For a local build on another team, open `macos/Runner.xcworkspace` in Xcode and select your team for the **Runner** target under **Signing & Capabilities**. Run the widget tests with `flutter test`.

## Credits

Thanks to **CorrectRoadH and the OpenTickly contributors** for building the self-hosted time tracker and the API that makes this client possible. Visit the [OpenTickly project](https://github.com/CorrectRoadH/OpenTickly) or read the [self-hosting guide](https://opentoggl.com/docs/self-hosting).

I’m Florian (flowdee), the developer of this Mac client. [Follow me on X (Twitter)](https://x.com/flowdee) or [explore my blog and projects](https://flowdee.dev/).
