<template>
    <card-component title="Country Payment Type" icon="ballot" id="countryPaymentTypeCard">
        <button class="btn btn-list btn-secondary" @click="switchTab('countryPaymentType')">List</button>

        <!--Tab Component -->
        <div v-if="!this.countryPaymentTypeListTab">
            <form @submit.prevent="upsertPaymentType">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="value" required>
                        <option v-for="country in countryList" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                </b-field>

                <b-field label="Payment Types" horizontal>
                    <ul class="d-flex flex-wrap align-items-center mb-0 font-weight-bold w-70">
                        <li v-for="countryPaymentMethod in countryPaymentMethods" :key="countryPaymentMethod.id"
                            class="mr-4 mb-2">
                            <b-form-checkbox
                                v-model="form[countryPaymentMethod.id]"
                                switch
                            >
                                {{ countryPaymentMethod.text }}
                            </b-form-checkbox>
                        </li>
                    </ul>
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

        <div v-if="this.countryPaymentTypeListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th style="width: 50px;">S/L</th>
                    <th>Country Name</th>
                    <th>Payment Types</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(countryPaymentType, index) in countryPaymentTypes" :key="countryPaymentType.id">
                    <td>{{ index += 1 }}</td>
                    <td>{{ countryPaymentType.country.name }}</td>
                    <td>
                        <ul class="d-flex flex-wrap align-items-center mb-0 font-weight-bold w-70">
                            <li v-for="countryPaymentMethod in countryPaymentMethods" :key="countryPaymentMethod.id"
                                class="mr-4 mb-2">
                                <b-form-checkbox
                                    :checked="countryPaymentType[countryPaymentMethod.id]"
                                    :disabled="true"
                                    switch
                                >
                                    {{ countryPaymentMethod.text }}
                                </b-form-checkbox>
                            </li>
                        </ul>
                    </td>
                    <td>{{ moment(countryPaymentType.modified_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <button class="btn btn-info" @click="editCountryPaymentType(countryPaymentType)">
                            Edit
                        </button>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>
    </card-component>
</template>

<script>
    import CardComponent from '../../admin/common/CardComponent';
    import mapValues from "lodash/mapValues";

    export default {
        name: 'CountryPaymentTypeComponent',
        components: {
            CardComponent
        },
        data() {
            return {
                isLoading: false,
                countryList: [],
                countryPaymentTypes: [],
                countryPaymentTypeListTab: false,
                value: null,
                form: {
                    id: null,
                    account_deposit: null,
                    cash_pickup: null,
                    wallet: null,
                    home_delivery: null,
                    card_pay: null,
                    instant_bank_credit: null,
                }
            }
        },
        mounted() {
            this.fetchCountry();
        },
        watch: {
            value(value) {
                this.fetchCountryPaymentType(value);
            }
        },
        methods: {
            fetchCountryPaymentTypes() {
                axios.get(`/api/fetch/country/payment/types`)
                    .then(response => {
                        this.countryPaymentTypes = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchCountryPaymentType(c_id) {
                axios.get(`/api/fetch/country/payment/type/${c_id}`)
                    .then(response => {
                        this.form = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            upsertPaymentType() {
                this.form.id = this.value;

                axios.post('/api/upsert/country/payment/type', this.form)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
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
            editCountryPaymentType(countryPaymentType) {
                this.form = countryPaymentType;
                this.value = this.form.id;

                this.countryPaymentTypeListTab = false;

                let countryPaymentTypeCard = document.getElementById('countryPaymentTypeCard');
                let offsetTop = countryPaymentTypeCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            },
            switchTab(id) {
                if (id === 'countryPaymentType') {
                    this.countryPaymentTypeListTab = !this.countryPaymentTypeListTab;
                    if (this.countryPaymentTypeListTab) {
                        this.fetchCountryPaymentTypes();
                    }
                }
            },
            reset() {
                this.value = null;
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                });

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                });
            }
        }
    }
</script>
