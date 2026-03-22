<template>
    <card-component title="JRF Agents" icon="ballot" id="jrfAgentAddressCard">
        <button class="btn btn-list btn-secondary" @click="switchTab('agentAddress')">List</button>

        <!--Tab Component-->
        <div v-if="!agentAddressListTab">
            <div class="lang-tab-nav">
                <div v-for="language in languageList" :class="(form.lang === language.id) ? 'active': ''"
                     @click="changeLang(language.id)" :title="language.name">
                    {{ language.code }}
                </div>
            </div>

            <form @submit.prevent="form.id ? updateAgent() : saveAgent()">
                <b-field label="Prefecture" horizontal v-b-tooltip.hover
                         title="You can select from the list or write anything.">
                    <b-input list="showPrefectureList" icon="" v-model="form.prefecture" placeholder="Prefecture"
                             required="required" maxlength="40" autocomplete="off"/>
                    <datalist id="showPrefectureList">
                        <option v-for="prefecture in prefectureList">
                            {{ prefecture }}
                        </option>
                    </datalist>
                </b-field>

                <b-field label="Agent Name" horizontal>
                    <b-input icon="" v-model="form.name" placeholder="Name" maxlength="80" required="required"/>
                </b-field>

                <b-field label="Address" horizontal>
                    <b-textarea icon="" v-model="form.address" placeholder="Address" maxlength="200" rows="5"
                                required="required"/>
                </b-field>

                <b-field label="Map URL" horizontal>
                    <b-input type="url" icon="" v-model="form.map_url" placeholder="Map URL"/>
                </b-field>

                <b-field label="Phone/Mobile" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.phone" placeholder="Phone" maxlength="80" required="required"/>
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

        <div v-if="agentAddressListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Lang</th>
                    <th>Prefecture</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Map URL</th>
                    <th>Phone</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(agentAddress, index) in agentAddresses" :key="agentAddress.id">
                    <td style="width: 50px;">{{ index += 1}}</td>
                    <td class="text-uppercase">
                        {{ agentAddress.lang }}
                    </td>
                    <td>{{ agentAddress.prefecture }}</td>
                    <td>{{ agentAddress.name }}</td>
                    <td>{{ agentAddress.address }}</td>
                    <td>
                        <a :href="agentAddress.map_url" class="btn btn-outline-info btn-sm" target="_blank">
                            Open Map URL
                        </a>
                    </td>
                    <td>{{ agentAddress.phone }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button type="button" class="btn btn-info" @click="editAgentAddress(agentAddress)">
                                Edit
                            </button>
                            <button class="btn btn-danger" @click="deleteAgentAddress(agentAddress.id)">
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
        name: 'JrfAgentsComponent',
        components: {
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                prefectureList: [],
                agentAddressListTab: false,
                agentAddresses: [],
                form: {
                    lang: 'en',
                    prefecture: null,
                    name: null,
                    address: null,
                    map_url: null,
                    phone: null,
                },
            }
        },
        mounted() {
            this.fetchAllPrefectureList();
        },
        methods: {
            fetchAllPrefectureList() {
                axios.get(`/api/fetch/all/prefecture/list`)
                    .then(response => {
                        this.prefectureList = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            fetchAgentAddresses() {
                axios.get(`/api/fetch/agent-addresses`)
                    .then(response => {
                        this.agentAddresses = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            fetchSingleAgentAddress(id) {
                axios.get(`/api/fetch/agent-address/${id}`)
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
            changeLang(lang = 'en') {
                this.form.lang = lang;
            },
            saveAgent() {
                axios
                    .post('/api/store/agent-address', this.form)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        });

                        this.form.id = null;
                        this.form.lang = null;
                        this.form.prefecture = null;
                        this.form.name = null;
                        this.form.address = null;
                        this.form.map_url = null;
                        this.form.phone = null;

                        this.fetchAllPrefectureList();
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            editAgentAddress(address) {
                this.form.id = address.id;
                this.form.lang = address.lang;
                this.form.prefecture = address.prefecture;
                this.form.name = address.name;
                this.form.address = address.address;
                this.form.map_url = address.map_url;
                this.form.phone = address.phone;

                this.agentAddressListTab = false;

                let jrfAgentAddressCard = document.getElementById('jrfAgentAddressCard');
                let offsetTop = jrfAgentAddressCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            },
            updateAgent() {
                axios
                    .post('/api/update/agent-address/' + this.form.id, this.form)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        });

                        this.fetchSingleAgentAddress(this.form.id);
                        this.fetchAllPrefectureList();
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            deleteAgentAddress(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/agent-address/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchAgentAddresses();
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
                if (id === 'agentAddress') {
                    this.agentAddressListTab = !this.agentAddressListTab;
                    if (this.agentAddressListTab) {
                        this.fetchAgentAddresses();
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

                this.changeLang('en');

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                })
            },
        }
    }
</script>
