<template>
    <card-component title="JRF Branches" icon="ballot" id="jrfBranchCard">
        <button class="btn btn-list btn-secondary" @click="switchTab('branchAddress')">List</button>

        <!--Tab Component-->
        <div v-if="!branchAddressListTab">
            <form @submit.prevent="saveBranch">
                <b-field label="Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="form.bCountry" required>
                        <option v-for="country in countryList" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                </b-field>
                <b-field label="Phone/Mobile" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.bPhone"
                                 placeholder="" required/>
                    </b-field>
                </b-field>
                <b-field label="FB Messenger" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.bMessenger"
                                 placeholder="" required/>
                    </b-field>
                </b-field>
                <b-field label="Email" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.bEmail"
                                 placeholder="" required/>
                    </b-field>
                </b-field>
                <b-field label="Fax" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.bFax"
                                 placeholder="" required/>
                    </b-field>
                </b-field>
                <b-field label="LINE/Zalo" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.bLineZalo"
                                 placeholder="" required/>
                    </b-field>
                </b-field>

                <hr>

                <b-field horizontal>
                    <b-field grouped>
                        <div class="control">
                            <b-button type="submit" variant="primary">
                                {{ form.id ? 'Update' : 'Submit' }}
                            </b-button>
                        </div>
                        <div class="control">
                            <b-button type="button" @click="reset">
                                Reset
                            </b-button>
                        </div>
                    </b-field>
                </b-field>
            </form>
        </div>

        <div v-if="branchAddressListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Country</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>
                        <abbr title="Facebook Messenger">FBM</abbr> Link
                    </th>
                    <th>LINE/Zalo</th>
                    <th>Fax</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(branchAddress, index) in branchAddresses" :key="branchAddress.id">
                    <td style="width: 50px;">{{ index += 1}}</td>
                    <td>{{ branchAddress.country.name }}</td>
                    <td>{{ branchAddress.phone_mobile }}</td>
                    <td>{{ branchAddress.email }}</td>
                    <td>{{ branchAddress.fb_mlink }}</td>
                    <td>{{ branchAddress.line_zalo }}</td>
                    <td>{{ branchAddress.fax }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-info" @click="editBranchAddress(branchAddress)">
                                Edit
                            </button>
                            <button class="btn btn-danger" @click="deleteBranchAddress(branchAddress.id)">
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
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'JrfBranchesComponent',
        components: {
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                branchAddressListTab: false,
                branchAddresses: [],
                countryList: [],
                form: {
                    bCountry: null,
                    bPhone: null,
                    bFax: null,
                    bLineZalo: null,
                    bMessenger: null,
                    bEmail: null,
                },
            }
        },
        mounted() {
            this.fetchCountry();
        },
        methods: {
            saveBranch() {
                axios
                    .post('/api/store/branch/address', this.form)
                    .then(response => {
                        this.$buefy.snackbar.open({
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
            fetchBranchAddresses() {
                axios.get(`/api/fetch/branch/addresses`)
                    .then(response => {
                        this.branchAddresses = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteBranchAddress(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/branch/address/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });
                                this.fetchBranchAddresses();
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
                if (id === 'branchAddress') {
                    this.branchAddressListTab = !this.branchAddressListTab;
                    if (this.branchAddressListTab) {
                        this.fetchBranchAddresses();
                    }
                }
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
                    type: 'is-success',
                    queue: false
                })
            },
            editBranchAddress(branchAddress) {
                this.form.id = branchAddress.id;
                this.form.bCountry = branchAddress.country.id;
                this.form.bPhone = branchAddress.phone_mobile;
                this.form.bFax = branchAddress.fax;
                this.form.bLineZalo = branchAddress.line_zalo;
                this.form.bMessenger = branchAddress.fb_mlink;
                this.form.bEmail = branchAddress.email;

                this.branchAddressListTab = false;

                let jrfBranchCard = document.getElementById('jrfBranchCard');
                let offsetTop = jrfBranchCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            }
        }
    }
</script>
