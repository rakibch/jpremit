<template>
    <div>
        <question-answer-editor-modal-box
            :is-active="isActiveModalBox"
            :form-data="formEditData"
            @cancel="cancelModalBox"
            @confirm="confirmModalBox"
        />

        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Q&A Section
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <card-component title="Question & Answers">
                <button class="btn btn-list btn-secondary" @click="switchTab('question')">
                    List
                </button>

                <div v-if="!this.questionListTab">
                    <div class="lang-tab-nav">
                        <div v-for="language in languageList" :class="(form.lang === language.id) ? 'active': ''"
                             @click="changeLang(language.id)" :title="language.name">
                            {{ language.code }}
                        </div>
                    </div>

                    <!--Tab component-->
                    <form @submit.prevent="submit()">
                        <b-field label="Question Category" message="" horizontal>
                            <b-select placeholder="Select Category" v-model="form.category" class="w-25" required>
                                <option value="register">Register</option>
                                <option value="send">Send</option>
                                <option value="receive">Receive</option>
                                <option value="jrf-wallet-app">JRF Wallet App</option>
                                <option value="jrf-card">JRF Card</option>
                                <option value="other">Others</option>
                            </b-select>
                        </b-field>

                        <b-field label="Question" message="" horizontal>
                            <b-form-input v-model="form.question" class="w-75"
                                          placeholder="Your question. Max 255 characters" maxlength="255"
                                          required="required"></b-form-input>
                        </b-field>
                        <b-field label="Answer" message="" horizontal>
                            <vue-editor v-model="form.answer" :editorToolbar="customToolbar"
                                        placeholder="Your Answer. Max 5000 characters"></vue-editor>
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

                <!-- List -->
                <div v-if="this.questionListTab">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th>S/L</th>
                            <th>Lang</th>
                            <th title="Question Category">
                                Q. Category
                            </th>
                            <th>Question</th>
                            <th>Answer</th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr v-for="(question, index) in questions" :key="question.id">
                            <td>{{ index += 1 }}</td>
                            <td>{{ question.lang }}</td>
                            <td>{{ question.category }}</td>
                            <td>{{ question.question }}</td>
                            <td v-html="question.answer "></td>
                            <td>{{ moment(question.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                            <td>
                                <button type="button" class="btn btn-info"
                                        @click="editQuestionAnswer(question)">Edit
                                </button>
                                <button type="button" class="btn btn-danger" @click="deleteQuestion(question.id)">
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
    import TitleBar from '../../components/admin/common/TitleBarComponent';
    import CardComponent from '../../components/admin/common/CardComponent';
    import mapValues from 'lodash/mapValues';
    import CheckboxPicker from '../../components/admin/common/pickers/CheckBoxPickerComponent';
    import RadioPicker from '../../components/admin/common/pickers/RadioPickerComponent';
    import FilePicker from '../../components/admin/common/pickers/FilePickerComponent';
    import HeroBar from '../../components/admin/common/HeroBarComponent';
    import {VueEditor} from "vue2-editor";
    import QuestionAnswerEditorModalBox from "../../components/admin/common/QuestionAnswerEditorModalBox";

    export default {
        name: 'QuestionAnswerForms',
        components: {
            HeroBar,
            FilePicker,
            RadioPicker,
            CheckboxPicker,
            CardComponent,
            TitleBar,
            VueEditor,
            QuestionAnswerEditorModalBox
        },
        data() {
            return {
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
                isLoading: false,
                questionListTab: false,
                quesAns: {},
                questions: [],
                isActiveModalBox: false,
                formEditData: {
                    id: '',
                    lang: '',
                    category: '',
                    question: '',
                    answer: '',
                    created_at: '',
                    updated_at: '',
                },
                form: {
                    lang: 'en',
                    question: null,
                    answer: null,
                    category: null
                },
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
        methods: {
            fetchAllQuestion() {
                axios.get(`/api/fetch/all/question/answer`)
                    .then(response => {
                        this.questions = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            editQuestionAnswer(question) {
                this.isActiveModalBox = true;
                this.formEditData = question;
            },
            confirmModalBox() {
                this.fetchAllQuestion();
            },
            cancelModalBox() {
                this.isActiveModalBox = false;
                this.formEditData = {};
            },
            deleteQuestion(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/question/answer/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchAllQuestion();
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
                if (id === 'question') {
                    this.questionListTab = !this.questionListTab;
                    if (this.questionListTab) {
                        this.fetchAllQuestion();
                    }
                }
            },
            changeLang(lang = 'en') {
                this.form.lang = lang;
            },
            submit() {
                this.quesAns.cat = this.form.category;
                this.quesAns.ques = this.form.question;
                this.quesAns.ans = this.form.answer;
                this.quesAns.lang = this.form.lang;

                axios
                    .post('/api/store/question/answer', this.quesAns)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        })

                        this.form.question = null;
                        this.form.answer = null;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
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
                });
            }
        }
    }
</script>

<style lang="scss" scoped>
    ::v-deep {
        .ql-editor {
            min-height: 220px !important;
        }

        .modal-wrapper {
            .ql-editor {
                min-height: 120px !important;
            }
        }
    }
</style>
