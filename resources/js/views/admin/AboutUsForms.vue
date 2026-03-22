<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            About Us Section
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <!--<ceo-image-message-component></ceo-image-message-component>-->
            <intro-video-upload-component></intro-video-upload-component>
            <picture-gallery-component></picture-gallery-component>
            <partner-logo-component></partner-logo-component>
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import CeoImageMessageComponent from '../../components/admin/about-us-forms/CeoImageMessageComponent'
    import PictureGalleryComponent from '../../components/admin/about-us-forms/PictureGalleryComponent'
    import PartnerLogoComponent from '../../components/admin/about-us-forms/PartnerLogoComponent'
    import IntroVideoUploadComponent from "../../components/admin/about-us-forms/IntroVideoUploadComponent";

    export default {
        name: 'AboutUsForms',
        components: {
            IntroVideoUploadComponent,
            HeroBar,
            TitleBar,
            CeoImageMessageComponent,
            PictureGalleryComponent,
            PartnerLogoComponent,
        },
        data() {
            return {
                isLoading: false,
            }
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
