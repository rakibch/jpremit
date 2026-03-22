<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Global Setup
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <country-activation-component/>
            <country-payment-type-component/>
            <bank-and-service-component/>
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import CountryActivationComponent from "../../components/admin/setup-forms/CountryActivationComponent";
    import BankAndServiceComponent from "../../components/admin/setup-forms/BankAndServiceComponent";
    import CountryPaymentTypeComponent from "../../components/admin/setup-forms/CountryPaymentTypeComponent";

    export default {
        name: 'SetupForms',
        components: {
            CountryPaymentTypeComponent,
            HeroBar,
            TitleBar,
            CountryActivationComponent,
            BankAndServiceComponent,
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
