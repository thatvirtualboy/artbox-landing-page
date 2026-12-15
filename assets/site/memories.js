// The original Then & Now pair stays visible without JavaScript.
const choices = document.querySelector('.choices');
const buttons = choices.querySelectorAll('button');
const picture = document.querySelector('.earlier img');
const caption = document.querySelector('.earlier figcaption');

buttons.forEach(button => {
  button.addEventListener('click', () => {
    const thumb = button.querySelector('img');
    picture.src = thumb.src;
    picture.alt = thumb.alt;
    caption.textContent = 'Mia, age ' + button.value;
    buttons.forEach(option => option.setAttribute('aria-pressed', String(option === button)));
  });
});
choices.hidden = false;
