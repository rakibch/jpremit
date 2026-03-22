<template>
    <card-component id="facebookPageCard" title="Facebook Pages" icon="facebook">
        <button class="btn btn-list btn-secondary" @click="switchTab('facebookPages')">List</button>

        <!--Tab component-->
        <div v-if="!this.facebookPageListTab">
            <form @submit.prevent="updateFacebookPage">
                <b-field label="Select Country" horizontal>
                    <b-select placeholder="Select Country Name" v-model="form.c_id" required="required">
                        <option v-for="country in countryList" :value="country.id">
                            {{ country.name }}
                        </option>
                    </b-select>
                </b-field>
                <b-field label="Facebook Page URL" horizontal>
                    <b-field>
                        <b-input icon="" name="fb_url" v-model="form.fb_url" placeholder="Facebook Page URL"
                                 required="required"/>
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
        <div v-if="this.facebookPageListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Country Name</th>
                    <th>Facebook Page URL</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(facebookPage, index) in facebookPages" :key="facebookPage.id">
                    <td style="width: 50px;">{{ index += 1 }}</td>
                    <td>{{ facebookPage.name }}</td>
                    <td>
                        <a :href="facebookPage.fb_url" target="_blank">
                            {{ facebookPage.fb_url }}
                        </a>
                    </td>
                    <td>{{ moment(facebookPage.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <button class="btn btn-info" @click="editFacebookPage(facebookPage)">
                            Edit
                        </button>
                        <button class="btn btn-danger" @click="deleteFacebookPage(facebookPage.id)">
                            Delete
                        </button>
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
    import {VueEditor} from "vue2-editor";

    export default {
        name: 'FacebookPageComponent',
        components: {
            CardComponent,
            VueEditor,
        },
        mounted() {
            this.fetchCountry();
        },
        data() {
            return {
                isLoading: false,
                countryList: [],
                facebookPages: [],
                facebookPageListTab: false,
                form: {
                    c_id: null,
                    fb_url: null,
                },
            }
        },
        methods: {
            fetchFacebookPages() {
                axios.get(`/api/fetch/country/facebook-pages`)
                    .then(response => {
                        this.facebookPages = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteFacebookPage(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/country/facebook-page/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchFacebookPages();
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
            editFacebookPage(facebookPage) {
                this.form.c_id = facebookPage.id;
                this.form.fb_url = facebookPage.fb_url;

                this.facebookPageListTab = false;

                let facebookPageCard = document.getElementById('facebookPageCard');
                let offsetTop = facebookPageCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            },
            updateFacebookPage() {
                axios
                    .post('/api/update/country/facebook-page', this.form)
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
                    });
            },
            switchTab(id) {
                if (id === 'facebookPages') {
                    this.facebookPageListTab = !this.facebookPageListTab;
                    if (this.facebookPageListTab) {
                        this.fetchFacebookPages();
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
            }
        }
    }
</script>
