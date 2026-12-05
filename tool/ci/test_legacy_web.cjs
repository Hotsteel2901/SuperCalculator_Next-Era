// Test only the legacy math engine, without DOM dependencies or page scripts.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const source = fs.readFileSync(path.join(__dirname, '../../index.html'), 'utf8');
const start = source.indexOf('window.SCMath = (function () {');
const end = source.indexOf('})();', start) + '})();'.length;
assert(start >= 0 && end > start);
const context = { window: {} };
vm.runInNewContext(source.slice(start, end), context);
const math = context.window.SCMath;
assert.equal(math.f1('-2^2', 0), -4);
assert.equal(math.f1('2^-3^2', 0), 1 / 512);
assert.equal(math.f1('2^3^2', 0), 512);
assert(Math.abs(math.f1('(-8)^(1/3)', 0) + 2) < 1e-12);
for (const invalid of ['1..2', '1e309', 'sin(1,2)', '(1/0)^0', 'constructor(1)']) {
  assert(Number.isNaN(math.f1(invalid, 0)), invalid);
}
context.window.customFuncs = { f: 'x+1', g: 'f(x)*2' };
assert.equal(math.f1('g(3)', 0), 8);
context.window.customFuncs.f = 'x+2';
assert.equal(math.f1('g(3)', 0), 10); // Cached AST must see current definitions.
context.window.customFuncs.f = 'g(x)';
assert(Number.isNaN(math.f1('g(3)', 0)));
console.log('Legacy Web math regression checks passed');
