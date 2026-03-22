<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            News Room
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <card-component title="Manage News Room" id="newsRoomCard">
                <button class="btn btn-list btn-secondary" @click="switchTab('news')">
                    List
                </button>

                <div v-if="!this.newsListTab">
                    <div class="lang-tab-nav">
                        <div v-for="language in languageList" :class="(form.lang === language.id) ? 'active': ''"
                             @click="changeLang(language.id)" :title="language.name">
                            {{ language.code }}
                        </div>
                    </div>

                    <!--Tab component-->
                    <form @submit.prevent="form.id ? updateNews() : storeNews()" enctype="multipart/form-data">
                        <input type="hidden" v-model="form.old_image">
                        <b-field label="Date" message="" horizontal>
                            <b-form-datepicker v-model="form.date" class="w-75"
                                               required="required"></b-form-datepicker>
                        </b-field>
                        <b-field label="Category" message="" horizontal>
                            <b-form-input v-model="form.category" class="w-75"
                                          placeholder="Category" maxlength="40"
                                          required="required"></b-form-input>
                        </b-field>
                        <b-field label="Title" message="" horizontal>
                            <b-form-input v-model="form.title" class="w-75"
                                          placeholder="Title" maxlength="255"
                                          required="required"></b-form-input>
                        </b-field>
                        <b-field label="Description" message="" horizontal>
                            <vue-editor v-model="form.description" :editorToolbar="customToolbar"
                                        placeholder="Description"></vue-editor>
                        </b-field>
                        <div v-if="form.old_image" class="d-flex flex-column align-items-center justify-content-center">
                            <b-field label="Currently uploaded image" horizontal class="w-25">
                                <div class="d-flex flex-column">
                                    <img :src="'/' + form.old_image" :alt="form.title" class="w-100">
                                    <button type="button" class="btn btn-danger rounded-0 px-4 w-100"
                                            @click="removeImage(form.id)">
                                        <i class="fa fa-trash"></i> Remove
                                    </button>
                                </div>
                            </b-field>
                        </div>
                        <b-field v-if="!form.old_image" label="Image" message="" horizontal>
                            <b-form-file
                                @change="handleFileObject"
                                ref="imagefile"
                                placeholder="Choose a file"
                            ></b-form-file>
                        </b-field>
                        <hr>
                        <b-field horizontal>
                            <b-field grouped>
                                <div class="control">
                                    <b-button type="submit" variant="info">
                                        {{ form.id ? 'Update' : 'Submit' }}
                                    </b-button>
                                </div>
                                <div class="control">
                                    <b-button type="button" @click="reset">Reset</b-button>
                                </div>
                            </b-field>
                        </b-field>
                    </form>
                </div>

                <!-- List -->
                <div v-if="this.newsListTab">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th>S/L</th>
                            <th>Lang</th>
                            <th>Date</th>
                            <th>Category</th>
                            <th>Title</th>
                            <th>Description</th>
                            <th>Image</th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr v-for="(news, index) in newsList" :key="news.id">
                            <td>{{ index += 1 }}</td>
                            <td class="text-uppercase">
                                {{ news.lang }}
                            </td>
                            <td class="text-nowrap">
                                {{ moment(news.date).format('DD MMM, YYYY') }}
                            </td>
                            <td>{{ news.category }}</td>
                            <td>{{ news.title }}</td>
                            <td v-if="news.description" v-html="news.description"></td>
                            <td v-else>N/A</td>
                            <td>
                                <a v-if="news.image" :href="'/' + news.image" target="_blank">
                                    <img :src="'/' + news.image" :alt="news.title" width="80" class="img-thumbnail">
                                </a>
                                <span v-else>N/A</span>
                            </td>
                            <td>{{ moment(news.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                            <td>
                                <button type="button" class="btn btn-info" @click="editNews(news)">Edit</button>
                                <button type="button" class="btn btn-danger" @click="deleteNews(news.id)">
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
    import _ from 'lodash'

    export default {
        name: 'NewsForms',
        components: {
            HeroBar,
            FilePicker,
            RadioPicker,
            CheckboxPicker,
            CardComponent,
            TitleBar,
            VueEditor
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
                newsList: [],
                newsListTab: false,
                form: {
                    id: null,
                    lang: 'en',
                    date: null,
                    category: null,
                    title: null,
                    description: null,
                    image: null,
                    old_image: null,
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
            fetchAllNews() {
                axios.get(`/api/fetch/all/news`)
                    .then(response => {
                        this.newsList = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchSingleNews(id) {
                axios.get(`/api/fetch/single/news/${id}`)
                    .then(response => {
                        this.form = response.data;
                        this.form.old_image = this.form.image;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            storeNews() {
                let formData = new FormData()
                _.each(this.form, (value, key) => {
                    if (!_.isEmpty(value)) {
                        formData.append(key, value);
                    }
                });

                axios
                    .post('/api/store/news', formData)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        })

                        this.form.id = null;
                        this.form.lang = null;
                        this.form.date = null;
                        this.form.category = null;
                        this.form.title = null;
                        this.form.description = null;
                        this.form.image = null;
                        this.form.old_image = null;
                        this.$refs.imagefile.reset();
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            handleFileObject(event) {
                this.form.image = event.target.files[0];
            },
            editNews(news) {
                this.form.id = news.id;
                this.form.lang = news.lang;
                this.form.date = news.date;
                this.form.category = news.category;
                this.form.title = news.title;
                this.form.description = news.description;
                this.form.image = news.image;
                this.form.old_image = news.image;

                this.newsListTab = false;

                let newsRoomCard = document.getElementById('newsRoomCard');
                let offsetTop = newsRoomCard.offsetTop - 80;
                window.scrollTo(0, offsetTop);
            },
            updateNews() {
                let formData = new FormData()
                _.each(this.form, (value, key) => {
                    if (!_.isEmpty(value)) {
                        formData.append(key, value);
                    }
                });

                axios
                    .post('/api/update/news/' + this.form.id, formData)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        });

                        this.fetchSingleNews(this.form.id);
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            deleteNews(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/news/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchAllNews();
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
            removeImage(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/remove/news/image/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchSingleNews(id);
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
                if (id === 'news') {
                    this.newsListTab = !this.newsListTab;
                    if (this.newsListTab) {
                        this.fetchAllNews();
                    }
                }
            },
            changeLang(lang = 'en') {
                this.form.lang = lang;
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                });

                this.changeLang('en');

                this.$refs.imagefile.reset();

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
