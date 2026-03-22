<template>
    <card-component title="Foreign Exchange Rates - (USD/JPY)" icon="ballot">
        <form @submit.prevent="submit">
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group row">
                                <label for="tts_buy" class="col-md-3 col-form-label">
                                    TTS Buy <i class="text-danger">*</i>
                                </label>
                                <div class="col-sm-9">
                                    <input type="number" v-model="form.tts_buy" id="tts_buy" class="form-control"
                                           required="required" step="any">
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group row">
                                <label for="tts_sell" class="col-md-3 col-form-label">
                                    TTS Sell <i class="text-danger">*</i>
                                </label>
                                <div class="col-sm-9">
                                    <input type="number" v-model="form.tts_sell" id="tts_sell" class="form-control"
                                           required="required" step="any">
                                    <small class="text-muted">
                                        <span class="text-warning">Note:</span> Enter a value here to update other
                                        fields.
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group row">
                                <label for="usd_buy" class="col-md-3 col-form-label">
                                    USD Buy <i class="text-danger">*</i>
                                </label>
                                <div class="col-sm-9">
                                    <input type="number" v-model="form.usd_buy" id="usd_buy" class="form-control"
                                           required="required" step="any">
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group row">
                                <label for="usd_sell" class="col-md-3 col-form-label">
                                    USD Sell <i class="text-danger">*</i>
                                </label>
                                <div class="col-sm-9">
                                    <input type="number" v-model="form.usd_sell" id="usd_sell" class="form-control"
                                           required="required" step="any">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <hr>

            <b-field horizontal>
                <b-field grouped>
                    <div class="control">
                        <b-button type="submit" variant="primary">Submit</b-button>
                    </div>
                    <div class="control">
                        <b-button type="button" @click="reset">Reset</b-button>
                    </div>
                </b-field>
            </b-field>
        </form>
    </card-component>
</template>

<script>
    import CardComponent from '../../admin/common/CardComponent'
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'ForeignExchangeRateComponent',
        components: {
            CardComponent
        },
        data() {
            return {
                isLoading: false,
                form: {
                    tts_buy: null,
                    tts_sell: null,
                    usd_buy: null,
                    usd_sell: null,
                },
            }
        },
        mounted() {
            this.fetchForeignExchangeRates();
        },
        watch: {
            'form.tts_sell': function () {
                if (this.form.tts_sell) {
                    this.form.tts_sell = parseFloat(this.form.tts_sell);
                    let tts_sell = this.form.tts_sell;
                    if (Number.isInteger(tts_sell)) {
                        this.form.tts_buy = tts_sell - 2;
                        this.form.usd_buy = tts_sell - 5;
                        this.form.usd_sell = tts_sell+5;
                    }
                    else {
                        let tts_buy_float = tts_sell-2;
                        this.form.tts_buy = tts_buy_float.toFixed(2);
                        let usd_buy = this.form.tts_sell - 5;
                        this.form.usd_buy = usd_buy.toFixed(2);
                        let usd_sell = tts_sell+5;
                        this.form.usd_sell = usd_sell.toFixed(2);
                    }
                } else {
                    this.form.tts_buy = null;
                    this.form.tts_sell = null;
                    this.form.usd_buy = null;
                    this.form.usd_sell = null;
                }
            }
        },
        methods: {
            fetchForeignExchangeRates() {
                axios.get(`/api/fetch/foreign-exchange-rates`)
                    .then(response => {
                        this.form = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            submit() {
                axios
                    .post('/api/store/foreign-exchange-rate', {
                        ...this.form
                    })
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        })
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                })

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    queue: false
                })
            }
        }
    }
</script>

<style lang="scss" scoped>
    .col-form-label {
        font-weight: 600;
    }
</style>

