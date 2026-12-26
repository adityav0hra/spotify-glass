(() => {
  const update = () => {
    const side = document.querySelector('.nWqHVdNL4CdxyvxYNFI8');
    if (side && !side.querySelector('.glass-brand')) {
      const brand = document.createElement('div');
      brand.className = 'glass-brand';
      const logo = new Image();
      logo.src = '/glass-logo.png';
      logo.alt = '';
      brand.append(logo,'Spotify');
      side.prepend(brand);
      new ResizeObserver(([entry]) => {
        brand.style.display = entry.contentRect.width < 180 ? 'none' : 'flex';
      }).observe(side);
    }
    const page = document.querySelector('[data-testid=home-page]');
    const main = document.querySelector('.BPRPH_jrStQIw2m2qfDl');
    if (!main) return;
    if (page) {
    const hour = new Date().getHours();
    const time = hour < 12 ? 'morning' : hour < 18 ? 'afternoon' : 'evening';
    page.style.setProperty('--salutation','"Good '+time+'"');
    }
    if (!page && !main.querySelector('[data-testid=playlist-page], [data-testid=playlist-tracklist]')) return;
    const layers = [];
    const minWidth = main.clientWidth * .8;
    for(const el of main.querySelectorAll('div:empty:not(.glass-clear,.glass-wash)')) {
      if (el.offsetHeight < 140 || el.offsetWidth < minWidth) continue;
      const style = getComputedStyle(el);
      if (style.position === 'absolute' && !el.textContent && (style.backgroundImage.includes('gradient') || style.backgroundColor !== 'rgba(0, 0, 0, 0)')) layers.push(el);
    }
    for (const el of layers) el.classList.add(page ? 'glass-clear' : 'glass-wash');
  };
  let frame;
  new MutationObserver(() => {
    if (!frame) frame = requestAnimationFrame(() => { frame = null; update(); });
  }).observe(document.body,{childList:true,subtree:true});
  update();
})();

// Match the crop on every layer including the hover player.
(() => {
  const popup = '.HrbnNN7vkqezs06y4T6p';
  const decorate = () => {
    const menu = document.querySelector(popup);
    if (!menu || !menu.getClientRects().length) return;
    for (const img of menu.querySelectorAll('img')) {
      const size = img.offsetWidth;
      if (size < 28 || size > 72) continue;
      let row = img.parentElement;
      while (row && row !== menu && row.offsetWidth < 220) row = row.parentElement;
      const isArtist = row && row !== menu && row.offsetHeight <= 80 &&
        (row.querySelector('a[href*="/artist/"]:only-child') && !row.querySelector('a[href*="/track/"]') ||
         Array.from(row.querySelectorAll('span,p,div')).some(n => n.textContent.trim() === 'Artist'));
      const round = isArtist || !!img.closest('a[href*="/artist/"],[data-testid*=artist]') ||
        ['50%','9999px','500px'].includes(getComputedStyle(img).borderTopLeftRadius);
      let layer = img.parentElement;
      while (layer && layer !== menu && Math.abs(layer.offsetWidth-size)<=2 && Math.abs(layer.offsetHeight-size)<=2) {
        layer.classList.add('glass-thumb');
        layer.classList.toggle('glass-round',round);
        layer = layer.parentElement;
      }
      if (layer && layer.offsetWidth > 220 && layer.offsetHeight <= 80) layer.classList.add('glass-entry');
    }
  };
  let queued = false;
  function schedule() {
    if (queued || !document.querySelector(popup)) return;
    queued = true;
    requestAnimationFrame(() => { queued = false; decorate(); });
  }
  new MutationObserver(schedule).observe(document.body,{childList:true,subtree:true});
  document.addEventListener('focusin', schedule);
  schedule();
})();
