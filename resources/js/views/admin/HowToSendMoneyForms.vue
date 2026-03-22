<template>
    <div>
        <how-to-send-register-editor-modal-box
            :is-active="isActiveModalBox"
            :form-data="formEditData"
            @cancel="cancelModalBox"
            @confirm="confirmModalBox"
        />

        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            How to Send Money Section
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <card-component title="How to Send Money - JRF Wallet" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToSendMoney.jrfWallet')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToSendMoneyJrfWalletListTab">
                    <form @submit.prevent="saveHowTo('howToSendMoney', 'jrfWallet')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToSendMoney']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToSendMoney', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['jrfWallet']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['jrfWallet']['step02']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 3:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['jrfWallet']['step03']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 4:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['jrfWallet']['step04']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                        </b-row>

                        <hr>

                        <b-field horizontal>
                            <b-field grouped>
                                <div class="control">
                                    <b-button type="submit" variant="primary">Submit</b-button>
                                </div>
                                <div class="control">
                                    <b-button type="button" @click="reset('howToSendMoney', 'jrfWallet')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToSendMoneyJrfWalletListTab">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th style="width: 50px;">
                                S/L
                            </th>
                            <th>Lang</th>
                            <th>Step</th>
                            <th style="width: 45%">
                                Content
                            </th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr v-for="(item, index) in howToSendMoneyJrfWalletList" :key="item.id">
                            <td style="width: 50px;">{{ index += 1 }}</td>
                            <td>{{ item.lang }}</td>
                            <td>{{ item.section }}</td>
                            <td v-html="item.content"></td>
                            <td>{{ moment(item.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                            <td>
                                <button type="button" class="btn btn-info"
                                        @click="editHowTo(item)">Edit
                                </button>
                                <button class="btn btn-danger" @click="deleteHowTo(item)">
                                    Delete
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </card-component>

            <card-component title="How to Send Money - Black Card" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToSendMoney.blackCard')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToSendMoneyBlackCardListTab">
                    <form @submit.prevent="saveHowTo('howToSendMoney', 'blackCard')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToSendMoney']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToSendMoney', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['blackCard']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['blackCard']['step02']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 3:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['blackCard']['step03']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                        </b-row>

                        <hr>

                        <b-field horizontal>
                            <b-field grouped>
                                <div class="control">
                                    <b-button type="submit" variant="primary">Submit</b-button>
                                </div>
                                <div class="control">
                                    <b-button type="button" @click="reset('howToSendMoney', 'blackCard')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToSendMoneyBlackCardListTab">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th style="width: 50px;">
                                S/L
                            </th>
                            <th>Lang</th>
                            <th>Step</th>
                            <th style="width: 45%">
                                Content
                            </th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr v-for="(item, index) in howToSendMoneyBlackCardList" :key="item.id">
                            <td style="width: 50px;">{{ index += 1 }}</td>
                            <td>{{ item.lang }}</td>
                            <td>{{ item.section }}</td>
                            <td v-html="item.content"></td>
                            <td>{{ moment(item.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                            <td>
                                <button type="button" class="btn btn-info"
                                        @click="editHowTo(item)">Edit
                                </button>
                                <button class="btn btn-danger" @click="deleteHowTo(item)">
                                    Delete
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </card-component>

            <card-component title="How to Send Money - Bank Transfer" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToSendMoney.bankTransfer')">List
                </button>

                <!-- Tab Component -->
                <div v-if="!this.howToSendMoneyBankTransferListTab">
                    <form @submit.prevent="saveHowTo('howToSendMoney', 'bankTransfer')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToSendMoney']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToSendMoney', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['bankTransfer']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['bankTransfer']['step02']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 3:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToSendMoney']['bankTransfer']['step03']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                        </b-row>

                        <hr>

                        <b-field horizontal>
                            <b-field grouped>
                                <div class="control">
                                    <b-button type="submit" variant="primary">Submit</b-button>
                                </div>
                                <div class="control">
                                    <b-button type="button" @click="reset('howToSendMoney', 'bankTransfer')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToSendMoneyBankTransferListTab">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th style="width: 50px;">
                                S/L
                            </th>
                            <th>Lang</th>
                            <th>Step</th>
                            <th style="width: 45%">
                                Content
                            </th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr v-for="(item, index) in howToSendMoneyBankTransferList" :key="item.id">
                            <td style="width: 50px;">{{ index += 1 }}</td>
                            <td>{{ item.lang }}</td>
                            <td>{{ item.section }}</td>
                            <td v-html="item.content"></td>
                            <td>{{ moment(item.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                            <td>
                                <button type="button" class="btn btn-info"
                                        @click="editHowTo(item)">Edit
                                </button>
                                <button class="btn btn-danger" @click="deleteHowTo(item)">
                                    Delete
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </card-component>

            <card-component title="How to Send Money - At Branch" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToSendMoney.atBranch')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToSendMoneyAtBranchListTab">
                    <form @submit.prevent="saveHowTo('howToSendMoney', 'atBranch')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToSendMoney']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToSendMoney', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="12">
                                <b-form-group
                                    label="Section Content:"
                                    class="font-weight-bold"
                                >
                                    <small class="d-block text-muted">
                                        <span class="text-warning">Note:</span>
                                        Please write anything into the content area.
                                    </small>
                                    <vue-editor v-model="form['howToSendMoney']['atBranch']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                        </b-row>

                        <hr>

                        <b-field horizontal>
                            <b-field grouped>
                                <div class="control">
                                    <b-button type="submit" variant="primary">Submit</b-button>
                                </div>
                                <div class="control">
                                    <b-button type="button" @click="reset('howToSendMoney', 'atBranch')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToSendMoneyAtBranchListTab">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th style="width: 50px;">
                                S/L
                            </th>
                            <th>Lang</th>
                            <th>Step</th>
                            <th style="width: 45%">
                                Content
                            </th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr v-for="(item, index) in howToSendMoneyAtBranchList" :key="item.id">
                            <td style="width: 50px;">{{ index += 1 }}</td>
                            <td>{{ item.lang }}</td>
                            <td>{{ item.section }}</td>
                            <td v-html="item.content"></td>
                            <td>{{ moment(item.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                            <td>
                                <button type="button" class="btn btn-info"
                                        @click="editHowTo(item)">Edit
                                </button>
                                <button class="btn btn-danger" @click="deleteHowTo(item)">
                                    Delete
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </card-component>
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import CardComponent from '../../components/admin/common/CardComponent'
    import mapValues from 'lodash/mapValues'
    import CheckboxPicker from '../../components/admin/common/pickers/CheckBoxPickerComponent'
    import RadioPicker from '../../components/admin/common/pickers/RadioPickerComponent'
    import FilePicker from '../../components/admin/common/pickers/FilePickerComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import HowToSendRegisterEditorModalBox from "../../components/admin/common/HowToSendRegisterEditorModalBox";
    import {VueEditor} from "vue2-editor";

    export default {
        name: 'HowToSendMoneyForms',
        components: {
            HeroBar,
            FilePicker,
            RadioPicker,
            CheckboxPicker,
            CardComponent,
            TitleBar,
            VueEditor,
            HowToSendRegisterEditorModalBox,
        },
        data() {
            return {
                isLoading: false,
                customToolbar: [
                    [{header: [false, 1, 2, 3, 4, 5, 6]}],
                    ["bold", "italic", "underline", "strike"], // toggled buttons
                    [
                        {align: ""},
                        {align: "center"},
                        {align: "right"},
                        {align: "justify"}
                    ],
                    ["blockquote", "code-block"],
                    [{list: "ordered"}, {list: "bullet"}, {list: "check"}],
                    [{indent: "-1"}, {indent: "+1"}],
                    [{color: []}, {background: []}],
                    ["link", "image", "video"],
                    ["clean"]
                ],
                howToSendMoneyJrfWalletListTab: false,
                howToSendMoneyJrfWalletList: [],
                howToSendMoneyBlackCardListTab: false,
                howToSendMoneyBlackCardList: [],
                howToSendMoneyBankTransferListTab: false,
                howToSendMoneyBankTransferList: [],
                howToSendMoneyAtBranchListTab: false,
                howToSendMoneyAtBranchList: [],
                isActiveModalBox: false,
                formEditData: {
                    id: '',
                    lang: '',
                    category: '',
                    subcategory: '',
                    section: '',
                    content: '',
                    created_at: '',
                    updated_at: '',
                },
                form: {
                    howToSendMoney: {
                        lang: 'en',
                        jrfWallet: {
                            step01: {
                                content: null,
                            }, step02: {
                                content: null,
                            }, step03: {
                                content: null,
                            }, step04: {
                                content: null,
                            },
                        }, blackCard: {
                            step01: {
                                content: null,
                            }, step02: {
                                content: null,
                            }, step03: {
                                content: null,
                            },
                        }, bankTransfer: {
                            step01: {
                                content: null,
                            }, step02: {
                                content: null,
                            }, step03: {
                                content: null,
                            },
                        }, atBranch: {
                            step01: {
                                content: null,
                            }
                        }
                    }
                }
            }
        },
        computed: {
            titleStack() {
                return [
                    'Admin',
                    'Forms'
                ]
            }
        },
        mounted() {
            //
        },
        methods: {
            changeLang(category, lang) {
                this.form[category]['lang'] = lang;
            },
            saveHowTo(category, subcategory) {
                if (_.isEmpty(this.form[category]['lang'])) {
                    return this.$buefy.snackbar.open({
                        message: 'Please select language tab first.',
                        type: 'is-danger',
                        queue: false
                    });
                }

                let formData = [];
                for (const [key, value] of Object.entries(this.form[category][subcategory])) {
                    if (_.isEmpty(value['content'])) continue;

                    let dataRow = {
                        lang: this.form[category]['lang'],
                        category: category,
                        subcategory: subcategory,
                        section: key,
                        content: value['content'],
                        created_at: this.moment().format("YYYY-MM-DD HH:mm:ss"),
                        updated_at: this.moment().format("YYYY-MM-DD HH:mm:ss"),
                    }
                    formData.push(dataRow);
                }

                axios.post('/api/store/howTo', {
                    formData: formData
                }).then(response => {
                    this.$buefy.snackbar.open({
                        message: response?.data?.message,
                        type: 'is-success',
                        queue: false,
                    });
                }).catch(error => {
                    this.$buefy.snackbar.open({
                        message: error?.response?.data?.message,
                        type: 'is-danger',
                        queue: false,
                    });
                });
            },
            fetchHowTo(category, subcategory) {
                axios.get(`/api/fetch/howTo/${category}/${subcategory}`)
                    .then(response => {
                        if (subcategory === 'jrfWallet') {
                            this.howToSendMoneyJrfWalletList = response.data
                        } else if (subcategory === 'blackCard') {
                            this.howToSendMoneyBlackCardList = response.data
                        } else if (subcategory === 'bankTransfer') {
                            this.howToSendMoneyBankTransferList = response.data
                        } else if (subcategory === 'atBranch') {
                            this.howToSendMoneyAtBranchList = response.data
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
            editHowTo(item) {
                this.isActiveModalBox = true;
                this.formEditData = item;
            },
            confirmModalBox() {
                this.fetchHowTo(this.formEditData['category'], this.formEditData['subcategory']);
            },
            cancelModalBox() {
                this.isActiveModalBox = false;
                this.formEditData = {};
            },
            deleteHowTo(item) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/howTo/` + item.id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchHowTo(item.category, item.subcategory);
                            })
                            .catch(error => {
                                this.$buefy.snackbar.open({
                                    message: error?.response?.data?.message,
                                    type: 'is-danger',
                                    queue: false,
                                });
                            })
                    }
                });
            },
            switchTab(id) {
                if (id === 'howToSendMoney.jrfWallet') {
                    this.howToSendMoneyJrfWalletListTab = !this.howToSendMoneyJrfWalletListTab;
                    if (this.howToSendMoneyJrfWalletListTab) {
                        this.fetchHowTo('howToSendMoney', 'jrfWallet');
                    }
                } else if (id === 'howToSendMoney.blackCard') {
                    this.howToSendMoneyBlackCardListTab = !this.howToSendMoneyBlackCardListTab;
                    if (this.howToSendMoneyBlackCardListTab) {
                        this.fetchHowTo('howToSendMoney', 'blackCard');
                    }
                } else if (id === 'howToSendMoney.bankTransfer') {
                    this.howToSendMoneyBankTransferListTab = !this.howToSendMoneyBankTransferListTab;
                    if (this.howToSendMoneyBankTransferListTab) {
                        this.fetchHowTo('howToSendMoney', 'bankTransfer');
                    }
                } else if (id === 'howToSendMoney.atBranch') {
                    this.howToSendMoneyAtBranchListTab = !this.howToSendMoneyAtBranchListTab;
                    if (this.howToSendMoneyAtBranchListTab) {
                        this.fetchHowTo('howToSendMoney', 'atBranch');
                    }
                }
            },
            reset(category, subcategory) {
                this.form[category][subcategory] = mapValues(this.form[category][subcategory], item => {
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

<style lang="scss" scoped>
    ::v-deep {
        .ql-editor {
            min-height: 130px !important;
        }
    }
</style>
