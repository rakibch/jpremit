<template>
    <card-component title="Bank & Services" icon="ballot">
        <button class="btn btn-list btn-secondary" @click="switchTab('bankService')">List</button>

        <!--Tab Component -->
        <div v-if="!this.bankServiceListTab">
            <form @submit.prevent="upsertServiceBanks">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="value"
                              @change="fetchCountryPType(value)" required>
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

                <b-field label="Bank/Service Name" horizontal>
                    <b-field>
                        <b-input icon="" v-model="bankService" required/>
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

        <div v-if="this.bankServiceListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th style="width: 50px;">S/L</th>
                    <th>Country</th>
                    <th>Payment Type</th>
                    <th>Bank Service</th>
                    <th>Created</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(bankService, index) in bankServices" :key="bankService.id">
                    <td>{{ index += 1 }}</td>
                    <td>{{ bankService.country.name }}</td>
                    <td>{{ bankService.payment_type }}</td>
                    <td>{{ bankService.bank_service }}</td>
                    <td>{{ moment(bankService.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-info" @click="editBankService(bankService)">
                                Edit
                            </button>
                            <button class="btn btn-danger" @click="deleteBankService(bankService.id)">Delete
                            </button>
                        </div>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>

    </card-component>
</template>

<script>
    import CardComponent from '../../admin/common/CardComponent';

    export default {
        name: 'SetupForms',
        components: {
            CardComponent
        },
        data() {
            return {
                id: null,
                isLoading: false,
                value: null,
                countryList: [],
                sraccDepoStat: null,
                srcashPickStat: null,
                srwalletStat: null,
                srhomeDelStat: null,
                srcardPayStat: null,
                srinsBankStat: null,
                bankServiceListTab: false,
                bankServices: [],
                bankService: null,
                paymentType: {},
                pTypeSelect: null,
                serviceBanks: {},
            }
        },
        mounted() {
            this.fetchCountry();
        },
        watch: {
            value(value) {
                this.fetchCountryPType(value);
            }
        },
        methods: {
            upsertServiceBanks() {
                this.serviceBanks['id'] = this.id;
                this.serviceBanks['country_id'] = this.value
                this.serviceBanks['payment_type'] = this.pTypeSelect
                this.serviceBanks['bank_service'] = this.bankService
                console.log(this.id);
                axios.post('/api/upsert/bank/service', this.serviceBanks)
                    .then(response => {
                        this.feeResponse = response.data;

                        this.$buefy.snackbar.open({
                            message: this.feeResponse.message,
                            type: 'is-success',
                            queue: false
                        });
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchBankServices() {
                axios.get(`/api/fetch/bank/services`)
                    .then(response => {
                        this.bankServices = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteBankService(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/bank/service/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });
                                this.fetchBankServices();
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
            editBankService(bankService){
                this.form = bankService;
                this.id = this.form.id;
                this.value = this.form.country.id;
                this.pTypeSelect = this.form.payment_type
                this.bankService =this.form.bank_service;
                this.bankServiceListTab = false;
            },
            switchTab(id) {
                if (id === 'bankService') {
                    this.bankServiceListTab = !this.bankServiceListTab;
                    if (this.bankServiceListTab) {
                        this.fetchBankServices();
                    }
                }
            },
            fetchCountryPType(id) {
                axios.get(`/api/fetch/country/payment/type/` + id)
                    .then(response => {
                        this.paymentType = response.data;

                        this.sraccDepoStat = this.paymentType['account_deposit'];
                        this.srcashPickStat = this.paymentType['cash_pickup'];
                        this.srwalletStat = this.paymentType['wallet'];
                        this.srhomeDelStat = this.paymentType['home_delivery'];
                        this.srcardPayStat = this.paymentType['card_pay'];
                        this.srinsBankStat = this.paymentType['instant_bank_credit'];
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
                this.statSwitch = false;
                this.pTypeSelect = null;
                this.bankService = null;

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                });
            }
        }
    }
</script>
