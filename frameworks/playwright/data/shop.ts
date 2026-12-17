export const PASSWORD = 'secret_sauce';

export const users = {
  standard: 'standard_user',
  lockedOut: 'locked_out_user',
  problem: 'problem_user',
  slow: 'performance_glitch_user',
  error: 'error_user',
  visual: 'visual_user',
};

// In the order the shop lists them by default: name, A to Z.
export const products = [
  { name: 'Sauce Labs Backpack', price: '$29.99' },
  { name: 'Sauce Labs Bike Light', price: '$9.99' },
  { name: 'Sauce Labs Bolt T-Shirt', price: '$15.99' },
  { name: 'Sauce Labs Fleece Jacket', price: '$49.99' },
  { name: 'Sauce Labs Onesie', price: '$7.99' },
  { name: 'Test.allTheThings() T-Shirt (Red)', price: '$15.99' },
];

export const BACKPACK = 'Sauce Labs Backpack';
export const BIKE_LIGHT = 'Sauce Labs Bike Light';
export const BOLT_SHIRT = 'Sauce Labs Bolt T-Shirt';
export const ONESIE = 'Sauce Labs Onesie';

export const customer = { firstName: 'Test', lastName: 'Shopper', postalCode: '560001' };

export const protectedPages = [
  '/inventory.html',
  '/inventory-item.html',
  '/cart.html',
  '/checkout-step-one.html',
  '/checkout-step-two.html',
  '/checkout-complete.html',
];
