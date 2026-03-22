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
            How To Register Section
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <card-component title="How to register - App" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToRegister.app')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToRegisterAppListTab">
                    <form @submit.prevent="saveHowTo('howToRegister', 'app')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToRegister']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToRegister', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['app']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['app']['step02']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 3:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['app']['step03']['content']"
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
                                    <b-button type="button" @click="reset('howToRegister', 'app')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToRegisterAppListTab">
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
                        <tr v-for="(item, index) in howToRegisterAppList" :key="item.id">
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

            <card-component title="How to register - Form" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToRegister.form')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToRegisterFormListTab">
                    <form @submit.prevent="saveHowTo('howToRegister', 'form')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToRegister']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToRegister', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['form']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['form']['step02']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 3:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['form']['step03']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 4:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['form']['step04']['content']"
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
                                    <b-button type="button" @click="reset('howToRegister', 'form')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToRegisterFormListTab">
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
                        <tr v-for="(item, index) in howToRegisterFormList" :key="item.id">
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

            <card-component title="How to register - Website" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToRegister.website')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToRegisterWebsiteListTab">
                    <form @submit.prevent="saveHowTo('howToRegister', 'website')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToRegister']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToRegister', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['website']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['website']['step02']['content']"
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
                                    <b-button type="button" @click="reset('howToRegister', 'website')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToRegisterWebsiteListTab">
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
                        <tr v-for="(item, index) in howToRegisterWebsiteList" :key="item.id">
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

            <card-component title="How to register - At Branch" icon="ballot" class="mb-5">
                <button class="btn btn-list btn-secondary" @click="switchTab('howToRegister.atBranch')">List</button>

                <!-- Tab Component -->
                <div v-if="!this.howToRegisterAtBranchListTab">
                    <form @submit.prevent="saveHowTo('howToRegister', 'atBranch')">
                        <b-row>
                            <b-col cols="12">
                                <div class="lang-tab-nav">
                                    <div v-for="language in languageList"
                                         :class="(form['howToRegister']['lang'] === language.id) ? 'active': ''"
                                         @click="changeLang('howToRegister', language.id)" :title="language.name">
                                        {{ language.code }}
                                    </div>
                                </div>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 1:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['atBranch']['step01']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 2:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['atBranch']['step02']['content']"
                                                :editorToolbar="customToolbar"></vue-editor>
                                </b-form-group>
                            </b-col>
                            <b-col cols="4">
                                <b-form-group
                                    label="Step 3:"
                                    class="font-weight-bold"
                                >
                                    <vue-editor v-model="form['howToRegister']['atBranch']['step03']['content']"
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
                                    <b-button type="button" @click="reset('howToRegister', 'atBranch')">
                                        Reset
                                    </b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <div v-if="this.howToRegisterAtBranchListTab">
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
                        <tr v-for="(item, index) in howToRegisterAtBranchList" :key="item.id">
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
    import moment from 'moment';

    export default {
        name: 'HowToRegisterForms',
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
                moment: moment,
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
                howToRegisterAppListTab: false,
                howToRegisterAppList: [],
                howToRegisterFormListTab: false,
                howToRegisterFormList: [],
                howToRegisterWebsiteListTab: false,
                howToRegisterWebsiteList: [],
                howToRegisterAtBranchListTab: false,
                howToRegisterAtBranchList: [],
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
                    howToRegister: {
                        lang: 'en',
                        app: {
                            step01: {
                                content: null
                            }, step02: {
                                content: null
                            }, step03: {
                                content: null
                            }
                        }, form: {
                            step01: {
                                content: null
                            }, step02: {
                                content: null
                            }, step03: {
                                content: null
                            }, step04: {
                                content: null
                            }
                        }, website: {
                            step01: {
                                content: null
                            }, step02: {
                                content: null
                            },
                        }, atBranch: {
                            step01: {
                                content: null
                            }, step02: {
                                content: null
                            }, step03: {
                                content: null
                            },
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
                        created_at: moment().format("YYYY-MM-DD HH:mm:ss"),
                        updated_at: moment().format("YYYY-MM-DD HH:mm:ss"),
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
                        if (subcategory === 'app') {
                            this.howToRegisterAppList = response.data
                        } else if (subcategory === 'form') {
                            this.howToRegisterFormList = response.data
                        } else if (subcategory === 'website') {
                            this.howToRegisterWebsiteList = response.data
                        } else if (subcategory === 'atBranch') {
                            this.howToRegisterAtBranchList = response.data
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
                })

            },
            switchTab(id) {
                if (id === 'howToRegister.app') {
                    this.howToRegisterAppListTab = !this.howToRegisterAppListTab;
                    if (this.howToRegisterAppListTab) {
                        this.fetchHowTo('howToRegister', 'app');
                    }
                } else if (id === 'howToRegister.form') {
                    this.howToRegisterFormListTab = !this.howToRegisterFormListTab;
                    if (this.howToRegisterFormListTab) {
                        this.fetchHowTo('howToRegister', 'form');
                    }
                } else if (id === 'howToRegister.website') {
                    this.howToRegisterWebsiteListTab = !this.howToRegisterWebsiteListTab;
                    if (this.howToRegisterWebsiteListTab) {
                        this.fetchHowTo('howToRegister', 'website');
                    }
                } else if (id === 'howToRegister.atBranch') {
                    this.howToRegisterAtBranchListTab = !this.howToRegisterAtBranchListTab;
                    if (this.howToRegisterAtBranchListTab) {
                        this.fetchHowTo('howToRegister', 'atBranch');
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
