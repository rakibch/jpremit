<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Language Section
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>

            <h3 class="text-danger mt-1">
                "Please don't stay here, <br>
                if you have no idea about the process."
            </h3>
        </hero-bar>
        <section class="section is-main-section" style="margin-bottom: 300px;">
            <b-overlay :show="isLoading" rounded="sm">
                <card-component title="Language Conversion" icon="ballot">
                    <form @submit.prevent="submit" enctype="multipart/form-data">
                        <b-field label="Select File" horizontal
                                 message="Please select your translation file. File Type must be .xlsx format.">
                            <b-form-file @change="onFileChange" ref="lang_file"
                                         accept="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"></b-form-file>
                        </b-field>

                        <b-field v-if="errors.lang_file" label=" " horizontal class="mx-4">
                            <ol>
                                <li v-for="error in errors.lang_file" class="text-danger">
                                    {{ error }}
                                </li>
                            </ol>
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
                </card-component>
            </b-overlay>
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent'
    import HeroBar from '../../components/admin/common/HeroBarComponent'
    import CardComponent from '../../components/admin/common/CardComponent'

    export default {
        name: 'LanguageForms',
        components: {
            HeroBar,
            TitleBar,
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                lang_file: null,
                errors: {}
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
            onFileChange(e) {
                this.lang_file = e.target.files[0];
            },
            submit() {
                this.isLoading = true;
                this.errors = {};

                let formData = new FormData();
                formData.append('lang_file', this.lang_file);

                axios
                    .post('/api/convert/language', formData, {
                        headers: {
                            'Content-Type': 'multipart/form-data',
                        }
                    })
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        });

                        this.isLoading = false;
                        this.errors = {};
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });

                        this.errors = error?.response?.data?.errors
                        this.isLoading = false;
                    });
            },
            reset() {
                this.lang_file = null
                this.errors = {}
                this.$refs.lang_file.reset();

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                })
            },
        }
    }
</script>
