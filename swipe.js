// Left/right swipe for the project and seminar cards on the phone pages.
(function () {
  [['projects', 'proj'], ['seminars', 'sem']].forEach(function (pair) {
    var section = document.getElementById(pair[0]);
    if (!section) return;
    section.style.touchAction = 'pan-y'; // keep vertical scrolling, handle sideways swipes here
    var x = null, y = 0;
    section.addEventListener('touchstart', function (e) {
      x = e.touches.length === 1 ? e.touches[0].clientX : null;
      if (x !== null) y = e.touches[0].clientY;
    }, { passive: true });
    section.addEventListener('touchend', function (e) {
      if (x === null) return;
      var dx = e.changedTouches[0].clientX - x, dy = e.changedTouches[0].clientY - y;
      x = null;
      if (Math.abs(dx) < 40 || Math.abs(dx) < Math.abs(dy) * 1.2) return;
      var button = section.querySelector('[data-car="' + pair[1] + '"][data-dir="' + (dx < 0 ? 1 : -1) + '"]');
      if (button) button.click();
    }, { passive: true });
  });
})();
