<template>
    <card-component title="Flyer Upload" icon="ballot">
        <button class="btn btn-list btn-secondary" @click="switchTab('countryFlyer')">List</button>

        <!--Tab Component-->
        <div v-if="!countryFlyerListTab">
            <form @submit.prevent="submit">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" required v-model="value">
                        <option v-for="country in countryList" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                </b-field>
                <b-field label="Flyer Upload" horizontal>
                    <flyer-file-picker v-model="flyer" :category="'flyer'" :cId="value"></flyer-file-picker>
                </b-field>

                <hr>
            </form>
        </div>

        <div v-if="countryFlyerListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Country Name</th>
                    <th>Flyer Link</th>
                    <th>Updated</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(countryFlyer, index) in countryFlyers" :key="countryFlyer.id">
                    <td style="width: 50px;">{{ index += 1}}</td>
                    <td>{{ countryFlyer.name }}</td>
                    <td>
                        <a :href="'/'+countryFlyer.flyer_url" target="_blank" class="btn btn-primary">
                            <i class="fa fa-file-pdf-o mr-2"></i> View Flyer
                        </a>
                    </td>
                    <td>{{ moment(countryFlyer.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-danger" @click="deleteCountryFlyer(countryFlyer.id)">
                                Delete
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
    import CardComponent from '../common/CardComponent'
    import FlyerFilePicker from "../common/pickers/FlyerFilePickerComponent";
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'FlyerUploadComponent',
        components: {
            CardComponent,
            FlyerFilePicker
        },
        data() {
            return {
                isLoading: false,
                flyer: null,
                value: null,
                countryList: [],
                countryFlyerListTab: false,
                countryFlyers: [],
                form: {
                    country: null,
                },
                customElementsForm: {
                    file: null
                },
            }
        },
        mounted() {
            this.fetchCountry();
        },
        methods: {
            fetchCountryFlyers() {
                axios.get(`/api/fetch/country/flyers`)
                    .then(response => {
                        this.countryFlyers = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteCountryFlyer(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/country/flyer/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });
                                this.fetchCountryFlyers();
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
            submit() {
                //
            },
            switchTab(id) {
                if (id === 'countryFlyer') {
                    this.countryFlyerListTab = !this.countryFlyerListTab;
                    if (this.countryFlyerListTab) {
                        this.fetchCountryFlyers();
                    }
                }
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                });

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false,
                })
            },
        }
    }
</script>
