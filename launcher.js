/**
 * Rewuu Feedback Forms - launcher for Google Tag Manager.
 * Copyright 2026 Rewuu
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *     https://www.apache.org/licenses/LICENSE-2.0
 */
(function () {
  'use strict';

  if (window.__rewuuFeedbackLauncherLoaded) {
    return;
  }
  window.__rewuuFeedbackLauncherLoaded = true;

  function safeLink(value) {
    if (typeof value !== 'string') {
      return '';
    }
    var link = value.trim();
    return link.indexOf('https://rewuu.com/f/') === 0 ? link : '';
  }

  function mount() {
    var config = window.__rewuuFeedbackConfig || {};
    var formLink = safeLink(config.formLink);
    if (!formLink) {
      return;
    }
    if (document.querySelector('[data-rewuu-feedback-launcher]')) {
      return;
    }

    var inline = config.showAs === 'inline';
    var link = document.createElement('a');
    link.href = formLink;
    link.target = '_blank';
    link.rel = 'noopener';
    link.textContent = 'Give feedback';
    link.setAttribute('data-rewuu-feedback-launcher', inline ? 'inline' : 'floating');
    link.setAttribute('aria-label', 'Give feedback');
    link.style.cssText = [
      'position:' + (inline ? 'relative' : 'fixed'),
      inline ? '' : 'right:20px',
      inline ? '' : 'bottom:20px',
      'z-index:2147483000',
      'display:inline-flex',
      'align-items:center',
      'justify-content:center',
      'padding:12px 20px',
      'border-radius:999px',
      'background:#08090a',
      'color:#ffffff',
      'font:600 14px/1 system-ui,-apple-system,Segoe UI,Roboto,Helvetica,Arial,sans-serif',
      'text-decoration:none',
      'box-shadow:0 6px 20px rgba(0,0,0,0.22)',
      'cursor:pointer'
    ].filter(Boolean).join(';') + ';';

    link.addEventListener('click', function () {
      var eventName =
        typeof config.eventName === 'string' && config.eventName
          ? config.eventName
          : 'rewuu_feedback_open';
      window.dataLayer = window.dataLayer || [];
      window.dataLayer.push({
        event: eventName,
        rewuu_feedback_form: formLink
      });
    });

    (document.body || document.documentElement).appendChild(link);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', mount);
  } else {
    mount();
  }
})();
