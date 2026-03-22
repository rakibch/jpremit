<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
                    {{ cLang.today_rates }}
                </div>
            </div>
            <div class="content-body w-75 mx-auto my-5">
                <div class="row">
                    <div class="col-md-8 offset-md-2 today-rates">
                        <b-table striped hover :items="items" :fields="fields" >
                            <template #cell(currency)="data">
                                <span  v-html="data.value" ></span>
                            </template>
                        </b-table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "TodayRatesPage",
        data() {
            return {
                fxRates: [],
                fields: [],
                items: [],
            };
        },
        watch: {
            fxRates(fxRates) {
                this.items = fxRates.map((item) => {
                    // return {
                    //     currency: `<img src="${item.flag_url}" alt="${item.country}" width="20" class="mr-2"> ${item.currency} - ${item.country}  ${item.payment_type_text}`,
                    //     fx_rate: item.fx_rate,
                    // };
                    let formattedFxRate = item.fx_rate;
                    if (item.country === 'Sri Lanka' && item.currency=='LKR') {
                        formattedFxRate = parseFloat(formattedFxRate).toFixed(4);
                    }
                    return {
                        currency: `<img src="${item.flag_url}" alt="${item.country}" width="20" class="mr-2"> ${item.currency} - ${item.country}  ${item.payment_type_text}`,
                        fx_rate: formattedFxRate,
                    };
                });
            },
            cLang(cLang) {
                this.fields = [
                    {
                        key: 'currency',
                        label: cLang.currency,
                        sortable: true
                    },
                    {
                        key: 'fx_rate',
                        label: cLang.exchange_rate,
                        sortable: true,
                        class: 'text-center',
                    }
                ];
            }
        },
        mounted() {
            this.fetchCountryFxRatesExtended();
        },
        methods: {
            fetchCountryFxRatesExtended() {
                axios.get(`/api/fetch/country/fx/rates/extended`)
                    .then(response => {
                        this.fxRates = response.data;
                    })
                    .catch(error => {
                        this.errors = error?.response?.data?.errors;
                    });
            },
        },
    };
</script>

<style lang="scss" >
    .body {
        .table th, .table td{
            padding-top: 0px;
            padding-bottom: 0px;
            padding-left: 8px;
        }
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
