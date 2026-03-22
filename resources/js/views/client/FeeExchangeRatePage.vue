<template>
    <div class="body p-0">
        <div class="banner">
            <div class="overlay text-uppercase">
                {{ cLang.fee_exchange_rate }}
            </div>
        </div>

        <calculator-component></calculator-component>
    </div>
</template>

<script>
    import CalculatorComponent from '../../components/client/common/CalculatorComponent';

    export default {
        name: "FeeExchangeRatePage",
        components: {
            CalculatorComponent
        },
    }
</script>

<style lang="scss" scoped>
    .body {
        .banner {
            background-image: url("/images/aboutusbg.png");

            .overlay {
                background-color: #6B000F;
                opacity: 0.9;
                padding: 5% 14%;
                font-size: 46px;
                line-height: 46px;
                color: white;
                font-weight: bold;
            }
        }
    }
</style>
