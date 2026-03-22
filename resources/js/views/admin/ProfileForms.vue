<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Profile
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <tiles>
                <profile-update-component class="tile is-child"/>

                <card-component title="Profile" icon="account" class="tile is-child">
                    <user-avatar-component class="image has-max-width is-aligned-center"/>

                    <hr>

                    <b-field label="Name">
                        <b-input :value="userName" custom-class="is-static" readonly/>
                    </b-field>
                    <hr>
                    <b-field label="E-mail">
                        <b-input :value="userEmail" custom-class="is-static" readonly/>
                    </b-field>
                </card-component>
            </tiles>

            <change-password-component/>
        </section>
    </div>
</template>

<script>
    import {mapState} from 'vuex'
    import CardComponent from '../../components/admin/common/CardComponent'
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import ProfileUpdateComponent from '../../components/admin/profile-forms/ProfileUpdateComponent'
    import ChangePasswordComponent from '../../components/admin/profile-forms/ChangePasswordComponent'
    import Tiles from '../../components/admin/common/TilesComponent'
    import UserAvatarComponent from '../../components/admin/common/UserAvatarComponent'

    export default {
        name: 'ProfileForms',
        components: {
            UserAvatarComponent,
            Tiles,
            ChangePasswordComponent,
            ProfileUpdateComponent,
            HeroBar,
            TitleBar,
            CardComponent
        },
        computed: {
            titleStack() {
                return [
                    'Admin',
                    'Profile'
                ]
            },
            ...mapState([
                'userName',
                'userEmail'
            ])
        }
    }
</script>
