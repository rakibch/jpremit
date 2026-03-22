<template>
    <div id="app" v-if="this.admin">
        <admin-nav-bar-component/>
        <admin-aside-menu-component :menu="menu"/>
        <router-view/>
        <admin-footer-component/>
    </div>
    <div class="container-fluid p-0" v-else>
        <client-header-component/>
        <router-view/>
        <client-footer-component id="footer"/>
    </div>
</template>

<script>
    import ClientHeaderComponent from './components/client/layouts/ClientHeaderComponent.vue';
    import ClientFooterComponent from './components/client/layouts/ClientFooterComponent.vue';

    import AdminNavBarComponent from './components/admin/layouts/AdminNavBarComponent';
    import AdminAsideMenuComponent from './components/admin/layouts/AdminAsideMenuComponent';
    import AdminFooterComponent from './components/admin/layouts/AdminFooterComponent';

    export default {
        components: {
            ClientHeaderComponent,
            ClientFooterComponent,
            AdminNavBarComponent,
            AdminAsideMenuComponent,
            AdminFooterComponent,
        },
        data() {
            return {
                fullPath: [],
                admin: false
            }
        },
        mounted() {
            this.fullPath = window.location.href;

            if (this.fullPath.includes('/admin')) {
                this.admin = true;

                $("html").addClass("has-spinner-active has-aside-left has-aside-mobile-transition has-navbar-fixed-top has-aside-expanded");
            }
        },
        computed: {
            menu() {
                let menuList = [
                    'General',
                    [
                        {
                            to: '/admin',
                            icon: 'desktop-mac',
                            label: 'Dashboard'
                        }
                    ],
                    'Add/Edit',
                    [
                        {
                            to: '/admin/toppageforms',
                            label: 'Top Page',
                            icon: 'square-edit-outline'
                        },
                        {
                            to: '/admin/aboutusforms',
                            label: 'About Us Page',
                            icon: 'square-edit-outline'
                        },
                        {
                            to: '/admin/commonforms',
                            label: 'Common',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/setupforms',
                            label: 'Setup',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/q&aforms',
                            label: 'Q&A Page',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/howtosendmoneyforms',
                            label: 'How to Send Money',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/howtoregisterforms',
                            label: 'How to Register',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/news',
                            label: 'News Room',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/rateforms',
                            label: 'Rates',
                            icon: 'view-list'
                        },
                    ],
                ]

                if (Vue.config.productionTip === false) {
                    menuList[3]?.push({
                            to: '/admin/languageforms',
                            label: 'Language',
                            icon: 'view-list'
                        },
                        {
                            to: '/admin/activitylogs',
                            label: 'Activity Logs',
                            icon: 'view-list'
                        });
                }

                return menuList;
            }
        },
    }
</script>
