<template>
    <card-component title="Rate - Country Wise" icon="ballot">
        <form @submit.prevent="submit">
            <b-field label="Country" horizontal>
                <b-select placeholder="Select Country Name" v-model="value" @change="fetchCountryPType(value,1)"
                          required>
                    <option v-for="(country, index) in countryList" :key="index" :value="country.id">
                        {{ country.name }}
                    </option>
                </b-select>
                <b-field label="Fx Rate" horizontal v-if="this.value">
                    <b-input icon="" v-model="form.fxrate" name="fx_rate" @change="ratePopulate(form.fxrate)"/>
                </b-field>
            </b-field>

            <b-field label="Account Deposit" horizontal v-if="this.accDepoStat == true">
                <b-field>
                    <b-input icon="" v-model="form.accDepo" name="ac_deposit"/>
                </b-field>
            </b-field>

            <b-field label="Cash Pickup" horizontal v-if="this.cashPickStat == true">
                <b-field>
                    <b-input icon="" v-model="form.cashPick" name="cash_pick"/>
                </b-field>
            </b-field>

            <b-field label="Wallet" horizontal v-if="this.walletStat == true">
                <b-field>
                    <b-input icon="" v-model="form.wallet" name="wallet"/>
                </b-field>
            </b-field>

            <b-field label="Home Delivery" horizontal v-if="this.homeDelStat == true">
                <b-field>
                    <b-input icon="" v-model="form.homeDel" name="home_delivery"/>
                </b-field>
            </b-field>

            <b-field label="Card Pay" horizontal v-if="this.cardPayStat == true">
                <b-field>
                    <b-input icon="" v-model="form.cardPay" name="card_pay"/>
                </b-field>
            </b-field>

            <b-field label="Instant Bank Credit" horizontal v-if="this.insBankStat == true">
                <b-field>
                    <b-input icon="" v-model="form.insBank" name="instant_bank"/>
                </b-field>
            </b-field>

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
        name: 'CountryWiseFxRateComponent',
        components: {
            CardComponent
        },
        data() {
            return {
                isLoading: false,
                accDepoStat: null,
                cashPickStat: null,
                walletStat: null,
                homeDelStat: null,
                cardPayStat: null,
                insBankStat: null,
                sraccDepoStat: null,
                srcashPickStat: null,
                srwalletStat: null,
                srhomeDelStat: null,
                srcardPayStat: null,
                srinsBankStat: null,
                form: {
                    fxrate: null,
                    accDepo: null,
                    cashPick: null,
                    wallet: null,
                    homeDel: null,
                    cardPay: null,
                    insBank: null,
                },
                value: '',
                pTypeSelect: null,
                paymentType: {},
                countryList: [],
                serviceRate: null,
                serviceRateCollection: {},
                sRateListTab: false,
                countryFees: []
            }
        },
        mounted() {
            this.fetchCountry();
        },
        methods: {
            ratePopulate(rate) {
                if (this.accDepoStat == true) {
                    this.form.accDepo = rate;
                }
                if (this.cashPickStat == true) {
                    this.form.cashPick = rate;
                }
                if (this.walletStat == true) {
                    this.form.wallet = rate;
                }
                if (this.homeDelStat == true) {
                    this.form.homeDel = rate;
                }
                if (this.cardPayStat == true) {
                    this.form.cardPay = rate;
                }
                if (this.insBankStat == true) {
                    this.form.insBank = rate;
                }
            },
            fetchCountryPType(id, category) {
                axios.get(`/api/fetch/country/payment/type/` + id)
                    .then(response => {
                        this.paymentType = response.data;
                        this.fetchCountryFXRates(id);

                        if (category === 2) {
                            this.sraccDepoStat = this.paymentType['account_deposit'];
                            this.srcashPickStat = this.paymentType['cash_pickup'];
                            this.srwalletStat = this.paymentType['wallet'];
                            this.srhomeDelStat = this.paymentType['home_delivery'];
                            this.srcardPayStat = this.paymentType['card_pay'];
                            this.srinsBankStat = this.paymentType['instant_bank_credit'];
                        } else {
                            this.accDepoStat = this.paymentType['account_deposit'];
                            this.cashPickStat = this.paymentType['cash_pickup'];
                            this.walletStat = this.paymentType['wallet'];
                            this.homeDelStat = this.paymentType['home_delivery'];
                            this.cardPayStat = this.paymentType['card_pay'];
                            this.insBankStat = this.paymentType['instant_bank_credit'];
                        }
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchCountryFXRates(category_id) {
                axios.get(`/api/fetch/country/details/` + category_id)
                    .then(response => {
                        let country = response.data;

                        this.form['fxrate'] = country.fx_rate;
                        this.form['accDepo'] = country.acc_depo;
                        this.form['cashPick'] = country.cash_pick;
                        this.form['wallet'] = country.wallet;
                        this.form['homeDel'] = country.home_del;
                        this.form['cardPay'] = country.card_pay;
                        this.form['insBank'] = country.insta_bank;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            submit() {
                let formData = {};
                formData['c_id'] = this.value;
                formData['fx_rate'] = this.form.fxrate;
                formData['acc_depo'] = this.form.accDepo;
                formData['cash_pick'] = this.form.cashPick;
                formData['wallet'] = this.form.wallet;
                formData['home_del'] = this.form.homeDel;
                formData['card_pay'] = this.form.cardPay;
                formData['insta_bank'] = this.form.insBank;

                axios
                    .post('/api/store/country/rate', {
                        ...formData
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
                this.value = null;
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
    //
</style>

