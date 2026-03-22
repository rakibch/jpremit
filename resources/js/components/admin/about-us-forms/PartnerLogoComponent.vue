<template>
    <card-component title="Partner Logos" icon="ballot">
        <button class="btn btn-list btn-secondary" @click="switchTab('partnerLogo')">List</button>

        <!--Tab Component-->
        <div v-if="!partnerLogoListTab">
            <form @submit.prevent="submit">
                <b-field label="Select Logo File" horizontal>
                    <partner-logo-picker v-model="customElementsForm.file" :category="'partner-logo'"/>
                </b-field>
                <b-field label=" " horizontal>
                    <b-field message="*Maximum image width is 180px" type="is-danger"></b-field>
                </b-field>
            </form>
        </div>

        <div v-if="partnerLogoListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Logo</th>
                    <th>Created</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(partnerLogo, index) in partnerLogos" :key="partnerLogo.id">
                    <td style="width: 50px;">{{ index += 1}}</td>
                    <td>
                        <a :href="'/' + partnerLogo.file_url" target="_blank">
                            <img :src="'/' + partnerLogo.file_url" alt="">
                        </a>
                    </td>
                    <td>{{ moment(partnerLogo.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>{{ moment(partnerLogo.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-danger" @click="deletePartnerLogo(partnerLogo.id)">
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
    import PartnerLogoPicker from "../common/pickers/PartnerLogoPickerComponent";
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'PartnerLogoComponent',
        components: {
            CardComponent,
            PartnerLogoPicker,
        },
        data() {
            return {
                isLoading: false,
                partnerLogos: [],
                partnerLogoListTab: false,
                customElementsForm: {
                    file: null
                },
            }
        },
        methods: {
            fetchPartnerLogos() {
                axios.get(`/api/logo/partner`)
                    .then(response => {
                        this.partnerLogos = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deletePartnerLogo(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/logo/partner/delete/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });
                                this.fetchPartnerLogos();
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
                if (id === 'partnerLogo') {
                    this.partnerLogoListTab = !this.partnerLogoListTab;
                    if (this.partnerLogoListTab) {
                        this.fetchPartnerLogos();
                    }
                }
            },
            submit() {
                //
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
                    queue: false,
                })
            },
        }
    }
</script>
