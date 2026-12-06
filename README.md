# launchqtcreator README

QtCreator is very useful for certain tasks! When working on Qt projects, there are things I find Qt Creator invaluable for -just too convenient to use anything else (almost). I often use Visual Studio Code and QtCreator together when working on c++/gui projects

![Qt Creator Launcher](src/images/selection_tool.gif)

## Features

- launches QtCreator or Qt Designer from within code with the click of a button

- launch selected file (*.ui,*.qrc, *.pro, CMakeLists.txt) from
  context menus on
  explorer view or in editor title, or from editor.

- if the path to QtCreator is empty then the user is prompted to
  supply the path via a file open dialog

- if the path to Qt Designer is empty then the user is prompted to
  supply the path via a file open dialog

- ui files can be opened directly in QtCreator or Qt Designer
  (dealers choice)

- *.pro, CMakeLists.txt project files can be opened in QtCreator

- *.qrc files can be opened in QtCreator

## Requirements

- Visual Studio Code
- QtCreator
- recommended that Qt frame work is also installed
- CMake is required for configuring software projects using CMake

For development, use Node.js 22.12 or later in the Node.js 22 release line to install the project's dependencies.
Run `npm ci` and `npm test` to compile and run the extension-host tests. Set `VSCODE_VERSION` to select a VS Code version; on headless Linux, run `xvfb-run -a npm test`.

To package and publish from PowerShell, run `npm run compile` followed by `.\update-vsix.ps1`. The script publishes to the VS Code Marketplace and archives previous VSIX files. Provide the publishing token through `VSCE_PAT` or the `.extensions` file in the parent directory. Run `.\tests\update-vsix.Tests.ps1` to test the script without publishing.

## Extension Settings

-'launchqtcreator.qtCreatorPath': configure path to use for launching QtCreator
-'launchqtcreator.qtDesignerPath': configure path to use for launching Qt Designer

## Known Issues

## Release Notes

## 0.2.5 - 2026-12

### Dependencies

The following lockfile changes include [PR #43](https://github.com/andisfar/LaunchQtCreator/pull/43) and subsequent release security updates, compared with the previous `develop` commit. Nested paths identify separate copies of a package.

| Dependency (lockfile path under `node_modules`) | Previous version | Updated version |
|---|---|---|
| `@azure/identity` | 4.13.1 | 4.14.1 |
| `@azure/msal-browser` | 5.9.0 | 5.31.0 |
| `@azure/msal-common` | 16.5.2 | 16.18.0 |
| `@azure/msal-node` | 5.1.5 | 7.2.4 |
| `@humanfs/core` | 0.19.1 | 0.19.2 |
| `@humanfs/node` | 0.16.7 | 0.16.8 |
| `@textlint/ast-node-types` | 15.6.0 | 15.8.0 |
| `@textlint/linter-formatter` | 15.6.0 | 15.8.0 |
| `@textlint/module-interop` | 15.6.0 | 15.8.0 |
| `@textlint/resolver` | 15.6.0 | 15.8.0 |
| `@textlint/types` | 15.6.0 | 15.8.0 |
| `@vscode/vsce` | 3.9.1 | 3.9.2 |
| `@vscode/vsce/node_modules/brace-expansion` | 5.0.5 | 5.1.2 |
| `@vscode/vsce/node_modules/glob` | 11.1.0 | 13.0.7 |
| `brace-expansion` | 1.1.14 | 1.1.22 |
| `bundle-name` | 4.1.0 | 4.1.1 |
| `cross-spawn` | 7.0.6 | 7.1.2 |
| `default-browser` | 5.4.0 | 5.5.1 |
| `fast-uri` | 3.1.1 | 3.1.9 |
| `fastq` | 1.20.1 | 1.20.3 |
| `flatted` | 3.4.2 | 3.6.0 |
| `form-data` | 4.0.5 | 4.0.6 |
| `fs-extra` | 11.3.4 | 11.4.1 |
| `globby/node_modules/ignore` | 7.0.5 | 7.0.17 |
| `hasown` | 2.0.2 | 2.0.4 |
| `is-wsl` | 3.1.0 | 3.1.1 |
| `js-yaml` | 4.1.1 | 4.3.2 |
| `linkify-it` | 5.0.0 | 5.0.2 |
| `markdown-it` | 14.1.1 | 14.3.3 |
| `mdurl` | 2.0.0 | 2.1.0 |
| `mocha` | 11.7.5 | 11.8.0 |
| `mocha/node_modules/brace-expansion` | 2.1.0 | 2.1.8 |
| `object-inspect` | 1.13.4 | 1.14.0 |
| `open` | 10.2.0 | 11.0.4 |
| `p-map` | 7.0.4 | 7.1.1 |
| `path-scurry` | 1.11.1 | 2.0.2 |
| `path-scurry/node_modules/lru-cache` | 10.4.3 | 11.5.4 |
| `qs` | 6.14.2 | 6.17.1 |
| `rc-config-loader` | 4.1.4 | 4.2.0 |
| `rimraf` | 2.7.1 | 3.0.2 |
| `side-channel` | 1.1.0 | 1.1.1 |
| `side-channel-list` | 1.0.0 | 1.0.1 |
| `spdx-license-ids` | 3.0.23 | 3.0.24 |
| `strip-ansi` | 6.0.1 | 7.2.0 |
| `table` | 6.9.0 | 6.10.2 |
| `tmp` | 0.2.5 | 0.2.7 |
| `tslint/node_modules/js-yaml` | 3.14.2 | 3.15.2 |
| `undici` | 7.25.0 | 7.30.5 |
| `vscode-test` | 1.4.1 | 1.6.1 |
| `vscode-test/node_modules/agent-base` | 4.3.0 | 6.0.2 |
| `vscode-test/node_modules/http-proxy-agent` | 2.1.0 | 4.0.1 |
| `vscode-test/node_modules/https-proxy-agent` | 2.2.4 | 5.0.1 |
| `wsl-utils` | 0.1.0 | 1.0.1 |
| `yargs` | 17.7.2 | 17.7.3 |
| `yauzl` | 3.3.0 | 3.4.0 |

- The declared `vscode-test` range remains `^1.4.1`; its resolved version changed to 1.6.1.
- The regenerated lockfile also added 62 package paths and removed 20. The incompatible `whatwg-encoding` override was removed, restoring `whatwg-encoding` 3.1.1 for the packaging tool. Its root project version was corrected from 0.2.3 to 0.2.5.
- Added `mocha-legacy` (Mocha 10.8.2) as a test-only dependency for compatibility with the VS Code 1.65 extension host.
- Fixed the Creator and Designer command icons to reference the bundled Qt SVG.
- CI now uses Node.js 22 and runs extension tests against VS Code 1.65 and stable, including against the built VSIX; development dependencies require Node.js 22.12 or later in the Node.js 22 release line.

## 0.2.4 - 2026-04

### Dependencies

- Bump `qs` from 6.14.1 to 6.14.2 in the npm_and_yarn group ([PR #41](https://github.com/andisfar/LaunchQtCreator/pull/41))

  Sourced from [qs's changelog](https://github.com/ljharb/qs/blob/main/CHANGELOG.md):

  - [Fix] `parse`: mark overflow objects for indexed notation exceeding `arrayLimit` ([#546](https://redirect.github.com/ljharb/qs/issues/546))
  - [Fix] `arrayLimit` means max count, not max index, in `combine`/`merge`/`parseArrayValue`
  - [Fix] `parse`: throw on `arrayLimit` exceeded with indexed notation when `throwOnLimitExceeded` is true ([#529](https://redirect.github.com/ljharb/qs/issues/529))
  - [Fix] `parse`: enforce `arrayLimit` on `comma`-parsed values
  - [Fix] `parse`: fix error message to reflect arrayLimit as max index ([#545](https://redirect.github.com/ljharb/qs/issues/545))
  
## 0.2.3 - 2026
  
- oops - forgot to commit changes and update the readme and change log.

## 0.2.2 - 2026

- various security updates from dependabot
- yarn dependency removed, uses only npm now.

## 0.2.1 - 2025

### FROM Dependbot:

[#40](https://github.com/andisfar/LaunchQtCreator/security/dependabot/40)

js-yaml has prototype pollution in merge (<<) #40
 Open Opened yesterday on js-yaml (npm) · yarn.lock
Dependabot cannot update to the required version
One or more other dependencies require a version that is incompatible with this update.

Transitive dependency js-yaml 4.1.0 is introduced via mocha 10.8.2 → js-yaml 4.1.0

| Package | Affected versions | Patched version |
|---------|-------------------|-----------------|
| js-yaml (npm) | < 4.1.1 | 4.1.1 |

### Impact

In js-yaml 4.1.0 and below, it's possible for an attacker to modify the prototype of the result of a parsed yaml document via prototype pollution (__proto__). All users who parse untrusted yaml documents may be impacted.

### Patches

Problem is patched in js-yaml 4.1.1.

### Workarounds

You can protect against this kind of attack on the server by using node --disable-proto=delete or deno (in Deno, pollution protection is on by default).

References
[Prototype_Pollution_Prevention_Cheat_Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Prototype_Pollution_Prevention_Cheat_Sheet.html)


## 0.2.0 - 2025-10-10

- Refactored TypeScript sources to modern patterns (async/await, const/let), safer process launching (execFile), and reliable file extension checks.
- Fixed test harness compatibility and removed deprecated Mocha API usage so integration tests run cleanly on CI.
- Minimum supported Visual Studio Code version updated to >= 1.65.0.

## 0.1.23

Updated Launch Qt Creator to keep up-to-date with dependabot suggestions on changes in dependency packages:

### Dependencies

- Bump tar-fs from 2.1.3 to 2.1.4 in the npm_and_yarn group across 1 directory (#37)

- Bumps the npm_and_yarn group with 1 update in the / directory: tar-fs.

- Updates tar-fs from 2.1.3 to 2.1.4

#### Commits

- f421a23 2.1.4
- c412fa1 refactor to same pattern as v3
- See full diff in [compare view](https://github.com/mafintosh/tar-fs/compare/v2.1.3...v2.1.4)

## 0.1.22

### Bumps the npm_and_yarn group with 1 update in the / directory: tmp

Updates tmp from 0.2.1 to 0.2.5

Changelog
Sourced from tmp's changelog.

v0.2.2 (2024-02-28)

🐛 Bug Fix

- Closes #268: Revert "fix #246: remove any double quotes or single quotes… (@​mbargiel)

📝 Documentation

- Closes #266: move paragraph on graceful cleanup to the head of the documentation (@​silkentrance)

Committers: 5

- Carsten Klein (@​silkentrance)
- Dave Nicolson (@​dnicolson)
- KARASZI István (@​raszi)
- Maxime Bargiel (@​mbargiel)
- @​robertoaceves

### Bumps the npm_and_yarn group with 1 update in the / directory: form-data

Updates form-data from 4.0.1 to 4.0.4

Changelog
Sourced from form-data's changelog.

- v4.0.4 - 2025-07-16

Commits

- [meta] add auto-changelog 811f682
- [Tests] handle predict-v8-randomness failures in node < 17 and node > 23 1d11a76
- [Fix] Switch to using crypto random for boundary values 3d17230
- [Tests] fix linting errors 5e34080
- [meta] actually ensure the readme backup isn’t published 316c82b
- [Dev Deps] update @ljharb/eslint-config 58c25d7
- [meta] fix readme capitalization 2300ca1

## 0.1.21

  -- Transitive dependency brace-expansion 1.1.11 is introduced via
      @vscode/vsce 2.32.0  ...  brace-expansion 1.1.11
      eslint 7.32.0  ...  brace-expansion 1.1.11
      glob 7.2.3  ...  brace-expansion 1.1.11
      tslint 5.20.1  ...  brace-expansion 1.1.11
      vscode-test 1.6.1  ...  brace-expansion 1.1.11
  
  -- Package                 Affected versions     Patched version
  -- brace-expansion (npm)   >= 1.0.0, <= 1.1.11   1.1.12

  -- A vulnerability was found in juliangruber brace-expansion up to 1.1.11/2.0.1/3.0.0/4.0.0. It has been rated as problematic.
     Affected by this issue is the function expand of the file index.js. The manipulation leads to inefficient regular expression complexity.
     The attack may be launched remotely. The complexity of an attack is rather high. The exploitation is known to be difficult.
     The exploit has been disclosed to the public and may be used. Upgrading to version 1.1.12, 2.0.2, 3.0.1 and 4.0.1 is able to address this issue.
     The name of the patch is a5b98a4f30d7813266b221435e1eaaf25a1b0ac5. It is recommended to upgrade the affected component.

==========

  -- Bumps the npm_and_yarn group with 1 update in the / directory: tar-fs.

  -- Updates tar-fs from 2.1.2 to 2.1.3

  -- Commits

    -- See full diff in compare [view](https://github.com/mafintosh/tar-fs/commits)**

## 0.1.20

  -- Bumps the npm_and_yarn group with 1 update in the / directory: tar-fs.

  -- Updates tar-fs from 2.1.1 to 2.1.2

  -- Commits

  -- d97731b 2.1.2

  -- fd1634e symlink tweak from main

  -- See full diff in [compare](https://github.com/mafintosh/tar-fs/compare/v2.1.1...v2.1.2)

## 0.1.19

- Extension now displays activation message to include version
- CVE-2025-22150 Moderate severity

  - undici  Version >= 6.0.0< 6.21.1 Upgrade to ~> 6.21.1
  - Defined in yarn.lock

- Impact
  - Undici fetch() uses Math.random() to choose the boundary for a multipart/form-data request. It is known that the output of Math.random() can be predicted if several of its generated values are known.
  If there is a mechanism in an app that sends multipart requests to an attacker-controlled website, they can use this to leak the necessary values. Therefore, An attacker can tamper with the requests going to the backend APIs if certain conditions are met.

  - Patches
    - This is fixed in 5.28.5; 6.21.1; 7.2.3.

    - Workarounds
      - Do not issue multipart requests to attacker controlled servers.

  - References
  
  - <https://hackerone.com/reports/2913312>
  - <https://blog.securityevaluators.com/hacking-the-javascript-lottery-80cc437e3b7f>

## 0.1.18

- "Open in Designer" fails when executed from palette #24:
  
  - Open from Explorer context menu still works (both designer and qtcreator)
  - Open from Editor Window context menu still works (both designer and qtcreator)
  - from the command palette (both designer and qtcreator), no longer supplied a valid URI object from the active editor window.
    to ensure that the command palette still functions the extension now checks for a valid URI object and an active editor window,
    which must have a document type open that the extension allows to be opened in either designer or qtcreator

## 0.1.17

- Sourced from cross-spawn's changelog:[url](https://github.com/moxystudio/node-cross-spawn/blob/master/CHANGELOG.md)
- 7.0.6 (2024-11-18) Bug Fixes
  - update cross-spawn version to 7.0.5 in package-lock.json (f700743)[url](https://github.com/moxystudio/node-cross-spawn/commit/f700743918d901eff92960e15a8dd68f87bd4176)
- 7.0.5 (2024-11-07) Bug Fixes
  - fix escaping bug introduced by backtracking (640d391)[url](https://github.com/moxystudio/node-cross-spawn/commit/640d391fde65388548601d95abedccc12943374f)
- 7.0.4 (2024-11-07) Bug Fixes
  - disable regexp backtracking (#160)[url](https://redirect.github.com/moxystudio/node-cross-spawn/issues/160) (5ff3a07)[url](https://github.com/moxystudio/node-cross-spawn/commit/5ff3a07d9add449021d806e45c4168203aa833ff)

## 0.1.16

- Bumps braces from 3.0.2 to 3.0.3.
  - Commits
    - 74b2db2 3.0.3
    - 88f1429 update eslint. lint, fix unit tests.
    - 415d660 Snyk js braces 6838727 (#40)
    - 190510f fix tests, skip 1 test in test/braces.expand
    - 716eb9f readme bump
    - a5851e5 Merge pull request #37 from coderaiser/fix/vulnerability
    - 2092bd1 feature: braces: add [maxSymbols](https://github.com/micromatch/braces/issues/...)
    - 9f5b4cf fix: [vulnerability](https://security.snyk.io/vuln/SNYK-JS-BRACES-6838727)
    - 98414f9 remove funding file
    - 665ab5d update keepEscaping doc (#27)
    - Additional commits viewable in [compare view](https://github.com/micromatch/braces/compare/3.0.2...3.0.3)

## 0.1.15

- @dependabot/npm_and_yarn/multi-7633470765:
  Bump tar and npm
  Removes [tar](https://github.com/isaacs/node-tar). It's no longer used after updating ancestor dependency [npm](https://github.com/npm/cli).
  These dependencies need to be updated together.
  - Removes `tar`
  - Updates `npm` from 9.9.3 to 10.5.2
  - [Release notes](https://github.com/npm/cli/releases)
  - [Changelog](https://github.com/npm/cli/blob/latest/CHANGELOG.md)
  - [Commits](npm/cli@v9.9.3...v10.5.2)

  ---
  updated-dependencies:
  - dependency-name: tar
    dependency-type: indirect
  - dependency-name: npm
    dependency-type: direct:production
  ...

  Signed-off-by: dependabot[bot] <support@github.com>

  Extension is now supported from Microsoft Visual Studio Code >= 1.75

## 0.1.14

- @dependbot xml2js is vulnerable to prototype pollution #9, update to 0.5.0

## 0.1.13

- @dependbot recommended updating npm package ip to 2.0.1 to include  patch affecting identification of private addresses

## 0.1.12

- @dependbot dependabot/npm_and_yarn/minimatch-and-mocha-3.1.2
- Bumps minimatch to 3.1.2 and updates ancestor dependency mocha. These dependencies need to be updated together.

## 0.1.11

- @dependabot dependabot bot deleted the dependabot/npm_and_yarn/npm-8.11.0
- addressed issue #14, "spaces in path file path makes designer fail to load"
-     this fix has only been tested on one machine: wrap file names in double quotes

## 0.1.10

- Bump minimist from 1.2.5 to 1.2.6

## 0.1.8

- updated ansi-regex to common version of at least 5.0.1

## 0.1.7

- fixed some spelling errors and markdown formatting errors in read me documents
- updated various dependencies to latest npm packages via 'npm update' (see changes in package-lock.json and package.json)
- Bump nth-check from 2.0.0 to 2.0.1, change required version of nth-check in css-select to ^2.0.1 as well
  @dependabot suggested the update (minus the css-select required version) and sited release notes for nth-check:
  v2.0.1 fixes:
  - Replace regex with hand-rolled parser for nth-expressions (#9) 9894c1d
  V2.0.1 internal:
  - chore(ci): Use Github Actions, Dependabot(#10) e02b4dd
  - Bump dependencies

## 0.1.6

- Bump path-parse from 1.0.6 to 1.0.7.
  This automated pull request fixes a security vulnerability. Bumps path-parse from 1.0.6 to 1.0.7.
  @dependabot Bump path-parse from 1.0.6 to 1.0.7 [fc8dc88].

- Updated vsix package published.

- previously unlisted security updates were posted in version 0.1.4 and0.1.5 prompting previously released vsix packages.

## 0.1.3 - Security update

- applied a security patch based on input
  from dependabot:
  CVE-2021-23358 (high severity)

  Vulnerable versions: >= 1.3.2, < 1.12.1
  Patched version: 1.12.1
  The package underscore from 1.13.0-0 and before 1.13.0-2, from 1.3.2 and
  before 1.12.1 are vulnerable to Arbitrary Code Execution via the template
  function, particularly when a variable property is passed as an argument
  as it is not sanitized.

- applied a security patch based on input from dependabot:
  CVE-2021-23337 (high severity)
  Vulnerable versions: < 4.17.21
  Patched version: 4.17.21
  lodash versions prior to 4.17.21 are vulnerable to Command Injection via the template function.

- Regular Expression Denial of Service (ReDoS) Affecting eslint package, versions >=1.4.0 <4.18.2
  Affected versions of this package are vulnerable to Regular Expression Denial of Service (ReDoS).
  This can cause an impact of about 10 seconds matching time for data 100k characters long.
  Affected versions of this package are vulnerable to Regular Expression Denial of Service (ReDoS).
  This can cause an impact of about 10 seconds matching time for data 100k characters long.
  Upgrade eslint to version 4.18.2 or higher.
  (info retrieved from: <https://snyk.io/vuln/npm:eslint:20180222>)

## 0.1.2

- fixed spelling errors in README.md (this document)

- package dependency updated y18n (The bare-bones
  internationalization library used by yargs.) from 4.0.0 to 4.0.1

## 0.1.1

- creating a new vsix package that contains the updated code reflecting the latest merged pull request from dependabot: Bump lodash from 4.17.15 to 4.17.19

## 0.1.0

- updated minimalist dependency version based on the following alert from GitHub:
- CVE-2020-7598
  high severity
  Vulnerable versions: < 0.2.1
  Patched version: 0.2.1
  minimist before 1.2.2 could be tricked into adding or modifying properties of Object.prototype using a "constructor" or "proto" payload.
- engines.vscode ^1.39.0 ==>> engines.vscode ^1.43.0 (requires vscode 1.43.0 or later)

### 0.0.9

- a dependency was updated for a security patch (acorn 7.1.0 -> 7.1.1), so Launch QtCreator has been bumped to 0.0.9

### 0.0.8

- fixed an issue where QtCreator failed to launch after setting the path for QtCreator
- fixed an issue where QtCreator was launched twice when opening an item in QtCreator
- fixed an issue where Qt Designer failed to launch after setting the path for Qt Designer

### 0.0.7

- Opens QtCreator or Qt Designer with no files via user selection from a Quick Pick.
- Added context menus for opening files in QtCreator or Qt Designer (as applicable),
  from the explorer, editor title, or editor.

### 0.0.6

- Changed information messages out with progress messages that disappear after a few seconds.

### 0.0.4

- removed -notour from LaunchQtCreator due to lack of support for this flag on linux

### 0.0.3

- added command to 'open in' for QtCreator: *.pro,*.ui, *.qrc, CMakeLists.txt files only
- added command to 'open in' for Qt Designer: *.ui files only
- commands are available on the selected file in the explorer window context menu
- commands are available on the open text editor window context menu
- commands are available on the open text editor title context menu

### 0.0.2

- added a separate ts script file for some creator commands
  - get the path to QtCreator, and then launch QtCreator
  - launch QtCreator

### 0.0.1

Initial release - added demo.gif

- updated the extension to use async functions and added some
  'exception' handling to help discover where failures might be
  happening when the extension is being used

The extension now will prompt for a path to the QtCreator executable with a FileOpen dialog

---

**Enjoy!**
