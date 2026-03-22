<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Rates
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <foreign-exchange-rate-component/>
            <country-wise-fx-rate-component/>
            <country-wise-service-rate-component/>
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import CountryWiseFxRateComponent from '../../components/admin/rate-forms/CountryWiseFxRateComponent'
    import CountryWiseServiceRateComponent from '../../components/admin/rate-forms/CountryWiseServiceRateComponent'
    import ForeignExchangeRateComponent from '../../components/admin/rate-forms/ForeignExchangeRateComponent'

    export default {
        name: 'RateForms',
        components: {
            HeroBar,
            TitleBar,
            CountryWiseFxRateComponent,
            CountryWiseServiceRateComponent,
            ForeignExchangeRateComponent,
        },
        computed: {
            titleStack() {
                return [
                    'Admin',
                    'Forms'
                ]
            }
        },
    }
</script>

<style lang="scss" scoped>
    //
</style>

