<template>
    <card-component id="countryActivationCard" title="Country Activation" icon="ballot">
        <button class="btn btn-list btn-secondary" @click="switchTab('activeCountryList')">List</button>

        <div v-if="!this.countryActivationListTab">
            <form @submit.prevent="submitCountryStatChange">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="value" @change="countryStatusCheck(value)"
                              required>
                        <option v-for="country in allCountryList" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                </b-field>
                <b-field label="Status" horizontal>
                    <b-switch v-model="statSwitch">
                        Inactive/Active
                    </b-switch>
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

        <div v-if="this.countryActivationListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th style="width: 50px;">S/L</th>
                    <th>Country Name</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(country, index) in countryList" :key="index">
                    <td>{{ index += 1 }}</td>
                    <td>{{ country.name }}</td>
                    <td>{{ moment(country.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-info" @click="editCountryActivation(country)">Edit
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
        name: 'CountryActivationComponent',
        components: {
            CardComponent
        },
        data() {
            return {
                isLoading: false,
                value: null,
                statSwitch: null,
                allCountryList: [],
                countryStatUpdate: {},
                countryActivationListTab: false,
                countryList: [],
            }
        },
        mounted() {
            this.fetchAllCountry();
        },
        methods: {
            submitCountryStatChange() {
                this.countryStatUpdate['cId'] = this.value;
                this.countryStatUpdate['updateStatus'] = this.statSwitch;

                axios.post(`/api/update/country/status`, this.countryStatUpdate)
                    .then(response => {
                        this.$buefy.toast.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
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
            fetchAllCountry() {
                axios.get(`/api/fetch/all/countries`)
                    .then(response => {
                        this.allCountryList = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            countryStatusCheck(id) {
                axios.get(`/api/fetch/country/status/` + id)
                    .then(response => {
                        this.countryStatus = response.data;

                        if (this.countryStatus['active'] == 1) {
                            this.statSwitch = true
                        } else {
                            this.statSwitch = false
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
            editCountryActivation(country) {
                this.value = country.id;
                this.statSwitch = Boolean(country.active);

                this.countryActivationListTab = false;

                let countryActivationCard = document.getElementById('countryActivationCard');
                let offsetTop = countryActivationCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            },
            switchTab(id) {
                if (id === 'activeCountryList') {
                    this.countryActivationListTab = !this.countryActivationListTab;
                    if (this.countryActivationListTab) {
                        this.fetchCountry();
                    }
                }
            },
            reset() {
                this.value = null;
                this.statSwitch = false;

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                });
            }
        }
    }
</script>
