<template>
    <aside
        v-show="isAsideVisible"
        class="aside is-placed-left is-expanded">
        <aside-tools-component :is-main-menu="true">
          <span slot="label">
            <strong>JRF</strong> Admin
          </span>
        </aside-tools-component>

        <div class="menu is-menu-main">
            <template v-for="(menuGroup, index) in menu">
                <p v-if="typeof menuGroup === 'string'" :key="index" class="menu-label">
                    {{ menuGroup }}
                </p>
                <aside-menu-list-component
                    v-else
                    :key="index"
                    :menu="menuGroup"
                    @menu-click="menuClick"
                />
            </template>
        </div>
    </aside>
</template>

<script>
    import {mapState} from 'vuex'
    import AsideToolsComponent from './aside-menu/AsideToolsComponent'
    import AsideMenuListComponent from './aside-menu/AsideMenuListComponent'

    export default {
        name: "AdminAsideMenuComponent",
        components: {
            AsideToolsComponent,
            AsideMenuListComponent,
        },
        props: {
            menu: {
                type: Array,
                default: () => []
            },
        },
        computed: {
            ...mapState([
                'isAsideVisible'
            ])
        },
        methods: {
            menuClick(item) {
                //
            }
        }
    }
</script>
