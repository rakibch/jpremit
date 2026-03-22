<template>
    <nav v-show="isNavBarVisible" id="navbar-main" class="navbar is-fixed-top">
        <div class="navbar-brand">
            <a class="navbar-item is-hidden-desktop" @click.prevent="menuToggleMobile">
                <b-icon :icon="menuToggleMobileIcon"/>
            </a>
            <div class="navbar-item has-control no-left-space-touch">
                <div class="control">
                    <input class="input" placeholder="Search everywhere..."/>
                </div>
            </div>
        </div>
        <div class="navbar-brand is-right">
            <a class="navbar-item navbar-item-menu-toggle is-hidden-desktop" @click.prevent="menuNavBarToggle">
                <b-icon :icon="menuNavBarToggleIcon" custom-size="default"/>
            </a>
        </div>
        <div class="navbar-menu fadeIn animated faster" :class="{'is-active':isMenuNavBarActive}">
            <div class="navbar-end">
                <a href="/" class="navbar-item has-divider text-primary" target="_blank">
                    <span>Visit Site</span>
                </a>

                <nav-bar-dropdown-menu-component class="has-divider has-user-avatar">
                    <user-avatar-component/>

                    <div class="is-user-name">
                        <span>{{ userName }}</span>
                    </div>

                    <div slot="dropdown" class="navbar-dropdown">
                        <!--<router-link
                            to="/admin/profile"
                            class="navbar-item"
                            exact-active-class="is-active"
                        >
                            <b-icon icon="account" custom-size="default"/>
                            <span>My Profile</span>
                        </router-link>
                        <hr class="navbar-divider"/>-->
                        <a href="/logout" class="navbar-item">
                            <b-icon icon="logout" custom-size="default"></b-icon>
                            <span>Log Out</span>
                        </a>
                    </div>
                </nav-bar-dropdown-menu-component>

                <a href="#" class="navbar-item has-divider is-desktop-icon-only" title="About">
                    <b-icon icon="help-circle-outline" custom-size="default"/>
                    <span>About</span>
                </a>
                <a href="/logout" class="navbar-item is-desktop-icon-only" title="Log out">
                    <b-icon icon="logout" custom-size="default"/>
                    <span>Log out</span>
                </a>
            </div>
        </div>
    </nav>
</template>

<script>
    import {mapState} from 'vuex';
    import UserAvatarComponent from '../common/UserAvatarComponent';
    import NavBarDropdownMenuComponent from "./navbar/NavBarDropdownMenuComponent";

    export default {
        name: "AdminNavBarComponent",
        components: {
            NavBarDropdownMenuComponent,
            UserAvatarComponent,
        },
        data() {
            return {
                isMenuNavBarActive: false
            }
        },
        computed: {
            menuNavBarToggleIcon() {
                return this.isMenuNavBarActive ? 'close' : 'dots-vertical'
            },
            menuToggleMobileIcon() {
                return this.isAsideMobileExpanded ? 'backburger' : 'forwardburger'
            },
            ...mapState(['isNavBarVisible', 'isAsideMobileExpanded', 'userName'])
        },
        mounted() {
            this.$router.afterEach(() => {
                this.isMenuNavBarActive = false
            })
        },
        methods: {
            menuToggleMobile() {
                this.$store.commit('asideMobileStateToggle')
            },
            menuNavBarToggle() {
                this.isMenuNavBarActive = !this.isMenuNavBarActive
            }
        }
    }
</script>
