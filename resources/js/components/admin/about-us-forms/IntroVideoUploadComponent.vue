<template>
    <card-component title="Intro Video" icon="ballot">
        <!--Tab Component-->
        <form @submit.prevent="submit">
            <b-field label="Currently uploaded video file"
                     class="d-flex flex-column align-items-center justify-content-center"
                     v-if="introVideo.file_url">
                <div class="d-flex flex-column w-30">
                    <video controls class="mr-2 w-100">
                        <source :src="'/' + introVideo.file_url" type="video/mp4">
                    </video>
                    <button type="button" class="btn btn-danger rounded-0 px-4"
                            @click="deleteIntroVideo(introVideo.id)">
                        <i class="fa fa-trash"></i> Remove
                    </button>
                </div>
            </b-field>

            <div v-if="!introVideo.file_url">
                <b-field label="Select Video File" horizontal>
                    <intro-video-picker-component :category="'intro-video'" @is-uploaded="cbIsUploadedDone"/>
                </b-field>
                <b-field label=" " horizontal>
                    <b-field message="*Maximum video file size 25 megabytes & file format only .mp4"
                             type="is-danger"></b-field>
                </b-field>
            </div>
        </form>
    </card-component>
</template>

<script>
    import CardComponent from '../common/CardComponent'
    import PartnerLogoPicker from "../common/pickers/PartnerLogoPickerComponent";
    import IntroVideoPickerComponent from "../common/pickers/IntroVideoPickerComponent";

    export default {
        name: 'IntroVideoUploadComponent',
        components: {
            IntroVideoPickerComponent,
            CardComponent,
            PartnerLogoPicker,
        },
        data() {
            return {
                isLoading: false,
                introVideo: {},
            }
        },
        mounted() {
            this.fetchIntroVideo();
        },
        methods: {
            cbIsUploadedDone(value){
                if(value){
                    this.fetchIntroVideo();
                }
            },
            fetchIntroVideo() {
                axios.get(`/api/fetch/introVideo`)
                    .then(response => {
                        this.introVideo = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteIntroVideo(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/introVideo/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.introVideo = {};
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
            submit() {
                //
            },
        }
    }
</script>
