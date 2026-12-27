// The handler with its default settings, as in its README.
const handler = require('serve-handler');
require('http').createServer((request, response) => handler(request, response, { public: 'site' })).listen(3000, '0.0.0.0');
