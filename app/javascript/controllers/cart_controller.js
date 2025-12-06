document.addEventListener('DOMContentLoaded', () => {
  const cart = JSON.parse(localStorage.getItem('cart')) || [];
  const notification = document.getElementById('notification');

  document.querySelectorAll('.buy-btn').forEach(btn => {
    btn.addEventListener('click', () => {
      const product = {
        id: btn.dataset.id,
        name: btn.dataset.name,
        price: parseFloat(btn.dataset.price)
      };
      cart.push(product);
      localStorage.setItem('cart', JSON.stringify(cart));

      notification.classList.add('show');
      setTimeout(() => notification.classList.remove('show'), 2000);
    });
  });
});


document.addEventListener('DOMContentLoaded', () => {
  const cartItemsContainer = document.getElementById('cart-items');
  const totalPriceEl = document.getElementById('total-price');
  const promoInput = document.getElementById('promo-code');
  const applyPromoBtn = document.getElementById('apply-promo');

  let cart = JSON.parse(localStorage.getItem('cart')) || [];
  let discount = 0;

  function renderCart() {
    cartItemsContainer.innerHTML = '';
    let total = 0;

    cart.forEach(item => {
      const div = document.createElement('div');
      div.classList.add('cart-item');
      div.innerHTML = `<strong>${item.name}</strong> - ${item.price} ₴`;
      cartItemsContainer.appendChild(div);
      total += item.price;
    });

    total = total - total * discount;
    totalPriceEl.textContent = total.toFixed(2) + ' ₴';
  }

  applyPromoBtn.addEventListener('click', () => {
    if(promoInput.value === 'DISCOUNT10') {
      discount = 0.10;
      alert('Промокод застосовано! -10%');
    } else {
      discount = 0;
      alert('Невірний промокод');
    }
    renderCart();
  });

  renderCart();
});
