<template>
    <card-component title="Service Rate" icon="ballot">
        <button class="btn btn-list btn-secondary" @click="switchTab('srate')">List</button>

        <!--Tab Component -->
        <div v-if="!this.serviceRateListTab">
            <form @submit.prevent="saveServiceRate">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="countryId"
                              @change="fetchCountryPType(countryId, 2)" required>
                        <option v-for="(country, index) in countryList" :key="index" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                    <b-select placeholder="Select Payment Type" v-model="pTypeSelect" required>
                        <option>Select Payment Type</option>
                        <option :value="'acc_depo'" v-if="sraccDepoStat">Account Deposit</option>
                        <option :value="'cash_pick'" v-if="srcashPickStat">Cash Pickup</option>
                        <option :value="'wallet'" v-if="srwalletStat">Wallet</option>
                        <option :value="'home_del'" v-if="srhomeDelStat">Home Delivery</option>
                        <option :value="'card_pay'" v-if="srcardPayStat">Card Pay</option>
                        <option :value="'insta_bank'" v-if="srinsBankStat">Instant Bank Credit</option>
                    </b-select>

                </b-field>

                <b-field label="Rate Slot" horizontal
                         message="*Please Check the List before entering new service rate">
                    <b-field>
                        <b-input placeholder="From" icon="" v-model="range_from" name="range_from" required/>
                    </b-field>
                    <b-field>
                        <b-input placeholder="To" icon="" v-model="range_to" name="range_to" required/>
                    </b-field>
                </b-field>

                <b-field label="Service Rate" horizontal>
                    <b-field>
                        <b-input icon="" v-model="serviceRate" required/>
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
        </div>

        <div v-if="this.serviceRateListTab">
            <form @submit.prevent="fetchServiceRate">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="countryId"
                              @change="fetchCountryPType(countryId, 2)" required>
                        <option v-for="(country, index) in countryList" :key="index" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                    <b-select placeholder="Select Payment Type" v-model="pTypeSelect" required>
                        <option>Select Payment Type</option>
                        <option :value="'acc_depo'" v-if="sraccDepoStat">Account Deposit</option>
                        <option :value="'cash_pick'" v-if="srcashPickStat">Cash Pickup</option>
                        <option :value="'wallet'" v-if="srwalletStat">Wallet</option>
                        <option :value="'home_del'" v-if="srhomeDelStat">Home Delivery</option>
                        <option :value="'card_pay'" v-if="srcardPayStat">Card Pay</option>
                        <option :value="'insta_bank'" v-if="srinsBankStat">Instant Bank Credit</option>
                    </b-select>
                </b-field>

                <hr>

                <b-field horizontal>
                    <b-field grouped>
                        <div class="control">
                            <b-button type="submit" variant="primary">Submit</b-button>
                        </div>
                    </b-field>
                </b-field>

                <hr>
            </form>
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Range</th>
                    <th>Service Fee</th>
                    <th>Created</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(cFees, index) in countryFees" :key="cFees.id">
                    <td style="width: 50px;">
                        {{ index += 1 }}
                    </td>
                    <td>{{ cFees.range_from }} - {{cFees.range_to}}</td>
                    <td>{{ cFees.service_fee }}</td>
                    <td>{{ moment(cFees.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-danger" @click="deleteServiceFee(cFees.id)">Delete</button>
                        </div>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>
    </card-component>
</template>

<script>
    import CardComponent from '../../admin/common/CardComponent'
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'CountryWiseServiceRateComponent',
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
                range_from: null,
                range_to: null,
                countryId: null,
                pTypeSelect: null,
                paymentType: {},
                countryList: [],
                allRate: {},
                serviceRate: null,
                serviceRateCollection: {},
                serviceRateListTab: false,
                countryFees: []
            }
        },
        mounted() {
            this.fetchCountry();
        },
        methods: {
            deleteServiceFee(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.post('/api/delete/service/rate/' + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                })
                                this.fetchServiceRate();
                            })
                            .catch(error => {
                                this.$buefy.snackbar.open({
                                    message: error?.response?.data?.message,
                                    type: 'is-danger',
                                    queue: false,
                                });
                            });
                    }
                });
            },
            switchTab(id) {
                if (id === 'srate') {
                    if (!this.countryId || !this.pTypeSelect) {
                        this.$buefy.snackbar.open({
                            message: "Country & Payment Type required.",
                            type: 'is-danger',
                            queue: false,
                        });
                    }

                    this.serviceRateListTab = !this.serviceRateListTab;
                    if (this.serviceRateListTab) {
                        this.fetchServiceRate()
                    }
                }
            },
            fetchServiceRate() {
                this.serviceRateCollection['country_id'] = this.countryId
                this.serviceRateCollection['payment_type'] = this.pTypeSelect

                axios.post('/api/country/service/fee/all', this.serviceRateCollection)
                    .then(response => {
                        this.countryFees = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            saveServiceRate() {
                this.serviceRateCollection['country_id'] = this.countryId
                this.serviceRateCollection['payment_type'] = this.pTypeSelect
                this.serviceRateCollection['range_from'] = this.range_from
                this.serviceRateCollection['range_to'] = this.range_to
                this.serviceRateCollection['service_fee'] = this.serviceRate

                axios.post('/api/store/country/service/rate', this.serviceRateCollection)
                    .then(response => {
                        this.feeResponse = response.data;
                        this.$buefy.snackbar.open({
                            message: this.feeResponse.message,
                            queue: false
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
            fetchCountryPType(id, category) {
                axios.get(`/api/fetch/country/payment/type/` + id)
                    .then(response => {
                        this.paymentType = response.data;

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
            reset() {
                this.countryId = null;
                this.pTypeSelect = null;
                this.range_from = null;
                this.range_to = null;
                this.serviceRate = null;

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

