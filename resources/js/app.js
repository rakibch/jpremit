/**
 * First we will load all of this project's JavaScript dependencies which
 * includes Vue and other libraries. It is a great starting point when
 * building robust, powerful web applications using Vue and Laravel.
 */

require('./bootstrap');
window.Vue = require('vue').default;

import Vue from 'vue'
import VueRouter from 'vue-router';

import Buefy from 'buefy'
import {BootstrapVue} from 'bootstrap-vue';

import axios from 'axios';
import VueAxios from 'vue-axios';

import lang from './lang';
import routes from './routes';
import store from './store';

import MixinMethods from './mixins/MixinMethods';
import MixinData from './mixins/MixinData';
import MixinFilters from './mixins/MixinFilters';

import App from './App.vue';

import 'bootstrap/dist/css/bootstrap.css';
import 'bootstrap-vue/dist/bootstrap-vue.css';

Vue.use(Buefy)
Vue.use(BootstrapVue);
Vue.use(VueRouter);

Vue.use(VueAxios, axios);

Vue.config.productionTip = false;

if (Vue.config.productionTip === true) {
    Vue.config.devtools = false;
    Vue.config.debug = false;
    Vue.config.silent = true;
}

let activeLang = 'en';
let cLang = lang[activeLang];

if (!localStorage.getItem('lang')) {
    localStorage.setItem('lang', activeLang);
} else {
    activeLang = localStorage.getItem('lang');
    cLang = lang[activeLang];
}

Vue.mixin({
    data() {
        return {
            activeLang: activeLang,
            cLang: cLang,
            ...MixinData,
        }
    },
    methods: {
        ...MixinMethods,
    },
    filters: {
        ...MixinFilters,
    }
});

const router = new VueRouter({
    mode: 'history',
    routes: routes,
    linkActiveClass: "active",
    linkExactActiveClass: "exact-active",
    scrollBehavior() {
        return {
            x: 0,
            y: 0
        }
    }
});

const app = new Vue({
    store,
    el: '#app',
    router: router,
    render: h => h(App),
});

/* Collapse mobile aside menu on route change */
router.afterEach(() => {
    store.commit('asideMobileStateToggle', false)
})
