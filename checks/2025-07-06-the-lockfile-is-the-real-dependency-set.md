**The manifest declares a range while the lockfile declares the exact resolved version and its integrity hash, and `npm ci` refuses to run without the lock instead of resolving from the manifest.**

```bash
cd /tmp && rm -rf lk && mkdir lk && cd lk
printf '{"name":"x","version":"1.0.0","dependencies":{"left-pad":"^1.3.0"}}\n' > package.json
npm ci --no-audit --no-fund 2>&1 | head -3
printf '{"lockfileVersion":3,"packages":{"node_modules/left-pad":{"version":"1.3.0","integrity":"sha512-Y3PcnF9azdy3mf0w+8oU0PIbzicJMix5z9Oj+q1eA/+GBYOM7BfH2L3wqb+gGMFGRDlkRmmrXMgoNlJKDEbBrA==","resolved":"https://registry.npmjs.org/left-pad/-/left-pad-1.3.0.tgz"}}}\n' > package-lock.json
python3 -c "import json;d=json.load(open('package-lock.json'))['packages']['node_modules/left-pad'];print('manifest range ^1.3.0 -> lock pins',d['version'],d['integrity'][:16])"
```

`npm ci` exits with `npm error code EUSAGE` and `can only install with an existing package-lock.json`, and the lock entry names `left-pad` at exactly `1.3.0` with a `sha512-` integrity value — the manifest never says which version installs.
Failure looks like a lockfile whose `version` disagrees with the manifest range, which is the drift `npm ci` refuses on, or a tree installed with `npm install` that rewrote the lock without anyone reading the diff.
