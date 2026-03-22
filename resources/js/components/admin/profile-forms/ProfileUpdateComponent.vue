<template>
    <card-component title="Edit Profile" icon="account-circle">
        <form @submit.prevent="submit">
            <b-field horizontal label="Avatar">
                <file-picker @file-stored="fileStored"/>
            </b-field>
            <hr>
            <b-field horizontal label="Name" :message="formNameMessage" :type="formNameType">
                <b-input v-model="form.name" name="name" required/>
            </b-field>
            <b-field horizontal label="E-mail" :message="formEmailMessage" :type="formEmailType">
                <b-input v-model="form.email" name="email" type="email" required/>
            </b-field>
            <hr>
            <b-field horizontal>
                <div class="control">
                    <button type="submit" class="button is-primary" :class="{'is-loading':isLoading}">
                        Submit
                    </button>
                </div>
            </b-field>
        </form>
    </card-component>
</template>

<script>
    import each from 'lodash/each'
    import {mapState} from 'vuex'
    import FilePicker from '../common/pickers/FilePickerComponent'
    import CardComponent from '../common/CardComponent'

    export default {
        name: 'ProfileUpdateForm',
        components: {
            CardComponent,
            FilePicker
        },
        data() {
            return {
                isFileUploaded: false,
                isLoading: false,
                errors: {},
                form: {
                    name: null,
                    email: null,
                    file_id: null,
                }
            }
        },
        computed: {
            formNameType() {
                return this.errors.name ? 'is-danger' : null
            },
            formNameMessage() {
                return this.errors.name ? this.errors.name[0] : 'Required. Your name'
            },
            formEmailType() {
                return this.errors.email ? 'is-danger' : null
            },
            formEmailMessage() {
                return this.errors.email ? this.errors.email[0] : 'Required. Your e-mail'
            },
            ...mapState([
                'userName',
                'userEmail'
            ])
        },
        mounted() {
            this.form.name = this.userName
            this.form.email = this.userEmail
        },
        methods: {
            fileStored(file) {
                this.isFileUploaded = true
                this.form.file_id = file.id

                if (this.form.name && this.form.email) {
                    this.submit()
                }
            },
            emitIsForbidden() {
                this.$emit('is-forbidden')
            },
            submit() {
                this.isFileUploaded = false
                this.isLoading = true
                this.errors = {}
                axios
                    .patch('/user', this.form)
                    .then(response => {
                        this.isLoading = false
                        this.$store.commit('user', response?.data?.data)
                        this.$buefy.snackbar.open({
                            message: 'Profile updated',
                            duration: 1000,
                            queue: false
                        })
                    })
                    .catch(error => {
                        this.isLoading = false
                        if (error?.response?.data?.errors) {
                            this.errors = error.response.data.errors
                        } else if (error.response.status === 403) {
                            this.$emit('is-forbidden')
                            this.errors = {
                                _all: ['Forbidden with demo account']
                            }
                        } else {
                            console.error(error.response)
                            this.errors = {
                                _all: ['An error occurred']
                            }
                        }

                        each(this.errors, error => {
                            this.$buefy.toast.open({
                                message: error[0],
                                type: 'is-danger'
                            })
                        })
                    })
            }
        },
        watch: {
            userName(newValue) {
                this.form.name = newValue
            },
            userEmail(newValue) {
                this.form.email = newValue
            }
        }
    }
</script>
