{{flutter_js}}
{{flutter_build_config}}

// Reports each startup step to the loading screen of index.html.
function reportStartupError(error) {
  console.error('Five Little Killer Stories could not start.', error);
  window.startupScreen?.fail();
}

_flutter.loader.load({
  onEntrypointLoaded: async (engineInitializer) => {
    try {
      window.startupScreen?.setPhase('engine');
      const appRunner = await engineInitializer.initializeEngine();
      window.startupScreen?.setPhase('opening');
      await appRunner.runApp();
      // index.html keeps the screen until Flutter emits flutter-first-frame.
    } catch (error) {
      reportStartupError(error);
    }
  },
}).catch(reportStartupError);
