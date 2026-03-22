<template>
    <ul :class="{'menu-list':!isSubmenuList}">
        <aside-menu-item-component
            v-for="(item,index) in menu"
            :key="index"
            :item="item"
            @menu-click="menuClick"
        />
    </ul>
</template>

<script>
    import AsideMenuItemComponent from './AsideMenuItemComponent'

    export default {
        name: 'AsideMenuListComponent',
        components: {
            AsideMenuItemComponent
        },
        props: {
            isSubmenuList: {
                type: Boolean,
                default: false
            },
            menu: {
                type: Array,
                default: () => []
            }
        },
        methods: {
            menuClick(item) {
                this.$emit('menu-click', item)
            }
        }
    }
</script>
