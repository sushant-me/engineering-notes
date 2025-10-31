# Prototype pollution in JavaScript (2025-10-31)

const target = {};
const payload = JSON.parse('{"__proto__":{"isAdmin":true}}');

function merge(dst, src) {
  for (const k of Object.keys(src)) {
    // reject the two dangerous keys before recursing
    if (k === '__proto__' || k === 'constructor' || k === 'prototype') continue;
    dst[k] = src[k];
  }
  return dst;
}
merge(target, payload);
console.log(({}).isAdmin);   // undefined
