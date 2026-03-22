// src/router/TwoFARoutes.js
import Setup2FA from "../components/2fa/Setup2FA";
import Verify2FA from "../components/2fa/Verify2FA";
import Register from "../components/2fa/Register";

export default [
    {
        path: '/2fa/setup',
        component: Setup2FA,
        name: '2fa.setup',
    },
    {
        path: '/2fa/verify',
        component: Verify2FA,
        name: '2fa.verify',
    },
    {
        path: '/register',
        component: Register,
        name: 'register',
    },
];
