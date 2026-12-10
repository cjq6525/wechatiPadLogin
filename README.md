# WeChat iPad Login Tweak

WeChat iPad-style login tweak for iOS 16.2 (Dopamine jailbreak).

## Build

GitHub Actions auto-builds on push to master. Download .deb from Actions artifacts.

## Install

```bash
sudo dpkg -i wechatiPadLogin_*.deb
```

## Files

- `tweak/Tweak.xm` — Logos tweak source (requires Theos to compile binary)
- `.github/workflows/build.yml` — CI workflow
