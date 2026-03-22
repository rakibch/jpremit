<template>
    <card-component title="JRF Global Offices" icon="ballot" id="jrfGlobalOfficeCard">
        <button class="btn btn-list btn-secondary" @click="switchTab('officeAddress')">List</button>

        <!--Tab Component-->
        <div v-if="!officeAddressListTab">
            <form @submit.prevent="saveOffice">
                <b-field label="Office Name" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.officeName"
                                 placeholder="" required/>
                    </b-field>
                </b-field>

                <b-field label="Address" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.officeAddress"
                                 placeholder="" required/>
                    </b-field>
                </b-field>

                <b-field label="Phone/Mobile" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.officePhone"
                                 placeholder="" required/>
                    </b-field>
                </b-field>
                <b-field label="Email" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.officeEmail"
                                 placeholder=""/>
                    </b-field>
                </b-field>
                <b-field label="Fax" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.officeFax"
                                 placeholder=""/>
                    </b-field>
                </b-field>
                <b-field label="Map Coordinates" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.officeMapCor"
                                 placeholder="Map URL (only src)." required/>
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

        <div v-if="officeAddressListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Office Name</th>
                    <th>Address</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>Fax</th>
                    <th>Location</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(officeAddress, index) in officeAddresses" :key="officeAddress.id">
                    <td style="width: 50px;">{{ index += 1}}</td>
                    <td>{{ officeAddress.office_name }}</td>
                    <td>{{ officeAddress.address }}</td>
                    <td>{{ officeAddress.phone_mobile }}</td>
                    <td>{{ officeAddress.email }}</td>
                    <td>{{ officeAddress.fax }}</td>
                    <td>
                        <iframe :src="officeAddress.coordination" width="150" height="100" style="border:0;"
                                allowfullscreen="" loading="lazy"
                                referrerpolicy="no-referrer-when-downgrade"></iframe>
                    </td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-info" @click="editOfficeAddress(officeAddress)">
                                Edit
                            </button>
                            <button class="btn btn-danger" @click="deleteOfficeAddress(officeAddress.id)">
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
        name: 'JrfOfficesComponent',
        components: {
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                officeAddressListTab: false,
                officeAddresses: [],
                form: {
                    officeAddress: null,
                    officeName: null,
                    officePhone: null,
                    officeEmail: null,
                    officeFax: null,
                    officeMapCor: null,
                },
            }
        },
        methods: {
            saveOffice() {
                axios
                    .post('/api/store/global/office/address', this.form)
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
            fetchOfficeAddresses() {
                axios.get(`/api/fetch/global/office/addresses`)
                    .then(response => {
                        this.officeAddresses = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteOfficeAddress(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/global/office/address/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchOfficeAddresses();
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
            editOfficeAddress(officeAddress) {
                this.form.id = officeAddress.id;
                this.form.officeAddress = officeAddress.address;
                this.form.officeName = officeAddress.office_name;
                this.form.officePhone = officeAddress.phone_mobile;
                this.form.officeEmail = officeAddress.email;
                this.form.officeFax = officeAddress.fax;
                this.form.officeMapCor = officeAddress.coordination;

                this.officeAddressListTab = false;
                let jrfGlobalOfficeCard = document.getElementById('jrfGlobalOfficeCard');
                let offsetTop = jrfGlobalOfficeCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            },
            switchTab(id) {
                if (id === 'officeAddress') {
                    this.officeAddressListTab = !this.officeAddressListTab;
                    if (this.officeAddressListTab) {
                        this.fetchOfficeAddresses();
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
        }
    }
</script>
