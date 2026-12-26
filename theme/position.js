(() => {
  const image = new Image();
  image.onload = () => {
    const style = document.documentElement.style;
    style.setProperty('--desktop-image','url("/desktop.jpg")');
    let prev = '';
    function position() {
      const w = screen.width, h = screen.height;
      const x = window.screenX - (screen.availLeft || 0), y = window.screenY;
      const key = [w,h,x,y].join();
      if (key === prev || document.hidden) return;
      prev = key;
      const scale = Math.max(w/image.width,h/image.height);
      const width = image.width*scale, height = image.height*scale;
      style.setProperty('--wall-size',width+'px '+height+'px');
      style.setProperty('--wall-pos',((w-width)/2-x)+'px '+((h-height)/2-y)+'px');
    }
    position();
    setInterval(position,100);
  };
  image.src = '/desktop.jpg';
})();
