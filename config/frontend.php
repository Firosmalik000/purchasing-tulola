<?php

return [
    // Keep performance audits on compiled assets even when Herd restarts Vite.
    'use_build' => (bool) env('VITE_USE_BUILD', false),
];
