<template>
    <b-field :label="label" :message="fieldFileMessage" :type="fieldFileType">
        <b-field>
            <b-upload v-model="file" @input="upload()">
                <a class="button is-primary">
                    <b-icon :icon="uploadButtonIcon" custom-size="default"/>
                    <span v-if="uploadButtonText">{{ uploadButtonText }}</span>
                </a>
            </b-upload>
            <a class="button is-danger" v-if="document"
               @click="deleteDocument(category)">
                <b-icon :icon="removeButtonIcon" custom-size="default"/>
                <span v-if="removeButtonText">{{ removeButtonText }}</span>
            </a>
            <div v-if="fileName" class="control">
                <a class="button is-static is-file-upload-label">
                    <span :title="fileName">{{ fileName }}</span>
                    <span class="delete" @click.prevent="dropFile"></span>
                </a>
            </div>
        </b-field>
    </b-field>
</template>

<script>
    import each from 'lodash/each'

    export default {
        name: 'DocFilePickerComponent',
        props: {
            category: {
                type: String,
                default: null,
            },
            label: {
                type: String,
                default: null,
            },
            message: {
                type: String,
                default: null,
            },
            currentFile: {
                default: null
            },
            document: {
                default: null
            }
        },
        data() {
            return {
                errors: {},
                file: null,
                uploadPercent: 0,
                isUploadSuccess: false,
            }
        },
        computed: {
            fieldFileMessage() {
                if (this.errors.file) {
                    return this.errors.file[0]
                }

                if (this.isUploadSuccess) {
                    return 'File uploaded.'
                }

                if (this.uploadPercent) {
                    return `Uploading ${this.uploadPercent}%`
                }

                return this.message
            },
            uploadButtonText() {
                return (this.fileName) ? null : 'Pick a file'
            },
            removeButtonText() {
                return (this.fileName) ? null : 'Remove'
            },
            uploadButtonIcon() {
                return (this.fileName) ? 'cloud-sync' : 'cloud-upload'
            },
            removeButtonIcon() {
                return (this.fileName) ? 'delete-circle' : 'delete'
            },
            fieldFileType() {
                return (this.errors.file) ? 'is-danger' : null
            },
            fileName() {
                if (this.file) {
                    return this.file.name
                }

                if (this.currentFile) {
                    return this.currentFile
                }

                return null
            }
        },
        methods: {
            upload(file) {
                this.errors = {}
                let formData = new FormData()
                formData.append('file', this.file)
                formData.append('category', this.category)

                this.isUploadSuccess = false

                axios
                    .post('/api/files/store/document', formData, {
                        headers: {
                            'Content-Type': 'multipart/form-data',
                        },
                        onUploadProgress: this.progressEvent
                    })
                    .then(response => {
                        this.isUploadSuccess = true

                        this.$emit('file-updated', response?.data?.status)
                        this.$emit('file-id-updated', null)
                    })
                    .catch(error => {
                        this.file = null
                        this.uploadPercent = 0

                        if (error?.response?.data?.errors) {
                            this.errors = error.response.data.errors
                        } else {
                            this.errors = {
                                _all: ['Upload Error.']
                            }
                        }

                        each(this.errors, error => {
                            this.$buefy.toast.open({
                                message: error[0],
                                type: 'is-danger',
                            })
                        })
                    })
            },
            dropFile() {
                this.file = null
                this.isUploadSuccess = false
                this.uploadPercent = 0

                this.$emit('file-updated', null)
                this.$emit('file-id-updated', null)
            },
            progressEvent(progressEvent) {
                this.uploadPercent = Math.round((progressEvent.loaded * 100) / progressEvent.total)
            },
            deleteDocument(category) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/files/delete/document/` + category)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.$emit('file-updated', response?.data?.status);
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
            }
        }
    }
</script>

