<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Top Page Section
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <slider-image-component></slider-image-component>
            <facebook-page-component></facebook-page-component>
            <!--<jrf-eco-card-component></jrf-eco-card-component>-->
            <!--<jrf-black-remit-card-component></jrf-black-remit-card-component>-->
            <review-component></review-component>
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import SliderImageComponent from "../../components/admin/top-page-forms/SliderImageComponent";
    import JrfEcoCardComponent from "../../components/admin/top-page-forms/JrfEcoCardComponent";
    import JrfBlackRemitCardComponent from "../../components/admin/top-page-forms/JrfBlackRemitCardComponent";
    import ReviewComponent from "../../components/admin/top-page-forms/ReviewComponent";
    import FacebookPageComponent from "../../components/admin/top-page-forms/FacebookPageComponent";

    export default {
        name: 'TopPageForms',
        components: {
            HeroBar,
            TitleBar,
            SliderImageComponent,
            JrfEcoCardComponent,
            JrfBlackRemitCardComponent,
            ReviewComponent,
            FacebookPageComponent,
        },
        computed: {
            titleStack() {
                return [
                    'Admin',
                    'Forms'
                ]
            }
        }
    }
</script>
