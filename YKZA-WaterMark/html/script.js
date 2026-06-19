let id = 0;

window.addEventListener('message', function (event) {
  let item = event.data;

  if(item.status === true) {
      id = item.id;
      $('#id').text(`ID: ${id}`); // 🔥 direct update
      display(true);
  } else {
      display(false);
  }
});

function display(bool) {
  if(bool) {
      $('.container').show();
  } else {
      $('.container').hide();
  }
}