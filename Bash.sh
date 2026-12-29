git branch -m master main
git fetch origin
git branch -u origin/main main
git remote set-head origin -a
git clone https://github.com/myscript/interactive-ink-examples-android
cd interactive-ink-examples-android
git clone https://github.com/myscript/interactive-ink-examples-ios
cd interactive-ink-examples-ios/Examples
git clone https://github.com/myscript/interactive-ink-examples-uwp
cd interactive-ink-examples-uwp
git clone https://github.com/myscript/interactive-ink-examples-wpf
cd interactive-ink-examples-wpf
