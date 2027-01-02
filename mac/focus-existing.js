// Focus an existing cc-box browser window instead of opening a duplicate.
// Usage: osascript -l JavaScript focus-existing.js <application name> <url-prefix>
function run(argv) {
  const appName = argv[0];
  const target = argv[1];
  try {
    const app = Application(appName);
    const wins = app.windows();
    for (let i = 0; i < wins.length; i++) {
      try {
        const u = String(wins[i].activeTab.url());
        if (u.indexOf(target) === 0) {
          try { wins[i].minimized = false; } catch (e) {}
          wins[i].index = 1;
          app.activate();
          return "found";
        }
      } catch (e) {}
    }
  } catch (e) {}
  return "not-found";
}
