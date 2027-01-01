// Google Analytics, without cookies.  Runs only on the live site, so local
// previews are not counted.  The ID comes from #:analytics in haunt.scm.
(function () {
  var me = document.currentScript, id = me.dataset.id;
  if (location.hostname !== me.dataset.host) return;

  // Google Analytics has no working setting for "no cookies", and sends
  // nothing if it cannot read its cookies back.  So keep them in memory:
  // they vanish when the page closes, and the browser never stores them.
  // The site itself uses no cookies.
  var jar = {};
  Object.defineProperty(document, 'cookie', {
    configurable: true,
    get: function () {
      return Object.keys(jar).map(function (k) { return k + '=' + jar[k]; }).join('; ');
    },
    set: function (text) {
      var pair = String(text).split(';')[0], eq = pair.indexOf('=');
      if (eq < 1) return;
      var expires = /;\s*expires=([^;]+)/i.exec(text), age = /;\s*max-age=(-?\d+)/i.exec(text);
      var gone = age ? +age[1] <= 0 : expires && Date.parse(expires[1]) <= Date.now();
      if (gone) delete jar[pair.slice(0, eq).trim()];
      else jar[pair.slice(0, eq).trim()] = pair.slice(eq + 1);
    }
  });

  window.dataLayer = window.dataLayer || [];
  window.gtag = function () { dataLayer.push(arguments); };
  gtag('js', new Date());
  gtag('config', id, {
    allow_google_signals: false,               // no cross-device tracking
    allow_ad_personalization_signals: false
  });
  var s = document.createElement('script');
  s.async = true;
  s.src = 'https://www.googletagmanager.com/gtag/js?id=' + encodeURIComponent(id);
  document.head.appendChild(s);
})();
