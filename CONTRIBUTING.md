# Contributing to Scirocco

## Reporting a problem

Open an [issue](https://github.com/scirocco-os/scirocco/issues) with the
version of Scirocco and the steps to reproduce the problem. Questions and ideas
go to the [discussions](https://github.com/scirocco-os/scirocco/discussions).

Scirocco does not patch the software it ships: report a bug of Niri, Dux Shell
or a Debian package to its own project.

## Translating the welcome window

The translations are in [`packages/scirocco/welcome/po`](packages/scirocco/welcome/po),
one `.po` file per language. Missing languages and texts stay in English.
Corrections to the existing ones are as welcome as new languages.

To add a language, copy `scirocco-welcome.pot` to a file named after its code,
such as `fr.po` or `pt_BR.po`, and set `Language` in its header to the same
code. Translate it with a text editor or a tool like
[Poedit](https://poedit.net), then open a pull request.

- Keep the names Scirocco, Debian, Niri and Dux Shell.
- Keep the words in braces, such as `{address}`, as they are.
- Keep the texts short: the window has a fixed size.

To try it on a Scirocco system, with `fr` as the example:

```sh
sudo apt install gettext
sudo mkdir -p /usr/share/locale/fr/LC_MESSAGES
sudo msgfmt --check -o /usr/share/locale/fr/LC_MESSAGES/scirocco-welcome.mo fr.po
LANGUAGE=fr /usr/libexec/scirocco-welcome/scirocco-welcome
```

After changing the texts in the code, `make translations` updates the `.pot`
and `.po` files.

## Changing the code

- Scirocco uses only packages from Debian and Dux Labs, without patches or
  third-party plugins.
- The `scirocco-*` packages hold configuration and branding. The only exceptions
  are the help window and the scripts the system needs to work.
- Removing them leaves a working Debian with Niri and Dux Shell.
- For anything larger than a fix, open a discussion first.

The [README](README.md#building-the-iso) explains how to build the packages and
the ISO.
