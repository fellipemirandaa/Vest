{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  onEntrypointLoaded: async function (engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine();
    const l = document.getElementById('loading');
    if (l) l.remove();
    await appRunner.runApp();
  },
}).catch(function () {
  const l = document.getElementById('loading');
  if (l) l.textContent = 'Não foi possível abrir o app neste navegador.';
});
