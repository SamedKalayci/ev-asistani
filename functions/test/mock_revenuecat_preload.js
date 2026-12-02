'use strict';

if (typeof globalThis.fetch === 'function') {
  const originalFetch = globalThis.fetch.bind(globalThis);
  globalThis.fetch = function mockedRevenueCatFetch(input, init) {
    const rawUrl = typeof input === 'string' ? input : input && input.url;
    if (typeof rawUrl === 'string' && rawUrl.startsWith('https://api.revenuecat.com/')) {
      const port = process.env.MOCK_RC_PORT;
      if (!port) {
        throw new Error('MOCK_RC_PORT is not set; refusing external RevenueCat request');
      }
      const parsed = new URL(rawUrl);
      const targetUrl = `http://127.0.0.1:${port}${parsed.pathname}${parsed.search}`;
      if (typeof input === 'string') {
        return originalFetch(targetUrl, init);
      }
      const nextReq = new Request(targetUrl, input);
      return originalFetch(nextReq, init);
    }
    return originalFetch(input, init);
  };
}
