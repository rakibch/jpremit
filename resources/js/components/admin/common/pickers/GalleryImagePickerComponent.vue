<template>
    <b-field :label="label" :message="fieldFileMessage" :type="fieldFileType">
        <b-field>
            <b-upload v-model="file" @input="upload()">
                <a class="button is-primary">
                    <b-icon :icon="uploadButtonIcon" custom-size="default"/>
                    <span v-if="uploadButtonText">{{ uploadButtonText }}</span>
                </a>
            </b-upload>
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
        name: 'GalleryImagePickerComponent',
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
            uploadButtonIcon() {
                return (this.fileName) ? 'cloud-sync' : 'cloud-upload'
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
                if(this.category=='null'||this.category==null||this.category=='')
                {
                    this.$buefy.toast.open({
                        message: 'Image not upload. Album name is required',
                        type: 'is-danger',
                        queue: false,
                    })
                    return
                }
                this.errors = {}
                let formData = new FormData()
                formData.append('file', this.file)
                formData.append('category', this.category)

                this.isUploadSuccess = false

                axios
                    .post('/api/store/gallery/image', formData, {
                        headers: {
                            'Content-Type': 'multipart/form-data',
                        },
                        onUploadProgress: this.progressEvent
                    })
                    .then(response => {
                        this.isUploadSuccess = true

                        this.$emit('file-updated', response?.data?.data)
                        this.$emit('file-id-updated', response?.data?.data?.id)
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
            }
        }
    }
</script>
