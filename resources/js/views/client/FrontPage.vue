<template>
    <div class="body p-0">
        <banner-component/>
        <why-chose-us-component/>
        <calculator-component/>
        <card-type-component/>
        <mobile-app-component/>
        <country-section-component/>
        <how-to-section-component/>
        <testimonial-component/>
        <newsroom-component />
    </div>
</template>

<script>
    import BannerComponent from "../../components/client/front-page/BannerComponent";
    import WhyChoseUsComponent from "../../components/client/front-page/WhyChoseUsComponent";
    import CalculatorComponent from '../../components/client/common/CalculatorComponent';
    import CardTypeComponent from "../../components/client/front-page/CardTypeComponent";
    import MobileAppComponent from "../../components/client/front-page/MobileAppComponent";
    import CountrySectionComponent from "../../components/client/front-page/CountrySectionComponent";
    import HowToSectionComponent from "../../components/client/front-page/HowToSectionComponent";
    import TestimonialComponent from "../../components/client/front-page/TestimonialComponent";
    import NewsroomComponent from "../../components/client/front-page/NewsroomComponent";

    export default {
        name: "FrontPage",
        components: {
            NewsroomComponent,
            BannerComponent,
            WhyChoseUsComponent,
            CalculatorComponent,
            CardTypeComponent,
            MobileAppComponent,
            CountrySectionComponent,
            HowToSectionComponent,
            TestimonialComponent,
        }
    };
</script>
