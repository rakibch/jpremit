<template>
    <card-component title="Picture Gallery" icon="ballot">
        <button class="btn btn-list btn-secondary" @click="switchTab('gallery')">List</button>

        <!-- Tab Component -->
        <div v-if="!this.galleryListTab">
            <form @submit.prevent="submit">
                <b-field label="Album Name" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.albumname"
                                 placeholder="Write new name for input as new album or use existing album name"
                                 name="name"/>
                    </b-field>
                </b-field>
                <b-field label="Image" horizontal>
                    <gallery-image-picker-component v-model="customElementsForm.file" :category="form.albumname"/>
                </b-field>
                <b-field label="Image" horizontal>
                    <gallery-image-picker-component v-model="customElementsForm.file" :category="form.albumname"/>
                </b-field>
                <b-field label="Image" horizontal>
                    <gallery-image-picker-component v-model="customElementsForm.file" :category="form.albumname"/>
                </b-field>
                <b-field label="Image" horizontal>
                    <gallery-image-picker-component v-model="customElementsForm.file" :category="form.albumname"/>
                </b-field>
                <b-field label="Image" horizontal>
                    <gallery-image-picker-component v-model="customElementsForm.file" :category="form.albumname"/>
                </b-field>
            </form>
        </div>

        <div v-if="this.galleryListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Album Name</th>
                    <th>Picture</th>
                    <th>Created</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(picture, index) in pictures" :key="picture.id">
                    <td style="width: 50px;">{{ index += 1 }}</td>
                    <td>{{ picture.album_name }}</td>
                    <td>
                        <a :href="'/'+picture.image_url" target="_blank">
                            <img :src="'/'+picture.image_url" width="150" class="img-thumbnail" alt="">
                        </a>
                    </td>
                    <td>{{ moment(picture.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>{{ moment(picture.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-danger" @click="deleteGalleryImage(picture.id)">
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
    import GalleryImagePickerComponent from "../common/pickers/GalleryImagePickerComponent";
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'PictureGalleryComponent',
        components: {
            CardComponent,
            GalleryImagePickerComponent
        },
        data() {
            return {
                isLoading: false,
                pictures: [],
                galleryListTab: false,
                form: {
                    albumname: null
                },
                customElementsForm: {
                    file: null
                },
            }
        },
        methods: {
            deleteGalleryImage(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/gallery/image/` + id)
                            .then(response => {
                                this.pictures = response.data;

                                this.$buefy.snackbar.open({
                                    message: this.pictures.message,
                                    type: 'is-success',
                                    queue: false
                                });

                                this.fetchGalleryAll();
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
            fetchGalleryAll() {
                axios.get(`/api/fetch/galleries`)
                    .then(response => {
                        this.pictures = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            switchTab(id) {
                if (id === 'gallery') {
                    this.galleryListTab = !this.galleryListTab;
                    if (this.galleryListTab) {
                        this.fetchGalleryAll();
                    }
                }
            },
            submit() {
                //
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                })

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                })
            },
        }
    }
</script>
