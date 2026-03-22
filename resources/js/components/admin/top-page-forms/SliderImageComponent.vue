<template>
    <card-component title="Slider Image" icon="play-box-outline" list="Banner List">
        <button class="btn btn-list btn-secondary" @click="switchTab('topBanner')">List</button>

        <div class="lang-tab-nav">
            <div @click="selectTab(1)">ENG</div>
        </div>

        <!--Tab component-->
        <div v-if="!topBannerListTab">
            <form @submit.prevent="submit">
                <b-field label="Image 01" horizontal>
                    <top-banner-picker-component v-model="customElementsForm.file"/>
                </b-field>
                <b-field label="Image 02" horizontal>
                    <top-banner-picker-component v-model="customElementsForm.file"/>
                </b-field>
                <b-field label="Image 03" horizontal>
                    <top-banner-picker-component v-model="customElementsForm.file"/>
                </b-field>
                <b-field message="*Required minimum image width is 1300px"></b-field>
            </form>
        </div>

        <div v-if="topBannerListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Image</th>
                    <th>Created</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(topBanner, index) in topBanners" :key="topBanner.id">
                    <td style="width: 50px;">{{ index += 1 }}</td>
                    <td>
                        <a :href="'/'+topBanner.file_url" target="_blank">
                            <img :src="'/'+topBanner.file_url" width="150" class="img-thumbnail" alt="">
                        </a>
                    </td>
                    <td>{{ moment(topBanner.created_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>{{ moment(topBanner.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-danger" @click="deleteTopBanner(topBanner.id)">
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
    import TopBannerPickerComponent from "../common/pickers/TopBannerPickerComponent";

    export default {
        name: 'SliderImageComponent',
        components: {
            TopBannerPickerComponent,
            CardComponent,
        },
        data() {
            return {
                topBanners: [],
                topBannerListTab: false,
                isLoading: false,
                customElementsForm: {
                    file: null
                }
            }
        },
        methods: {
            fetchTopBanners() {
                axios.get(`/api/top/banner`)
                    .then(response => {
                        this.topBanners = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteTopBanner(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/banner/image/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });
                                this.fetchTopBanners();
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
                if (id === 'topBanner') {
                    this.topBannerListTab = !this.topBannerListTab;
                    if (this.topBannerListTab) {
                        this.fetchTopBanners();
                    }
                }
            },
            selectTab(selectedTab) {
                this.currentTab = selectedTab
            },
            submit(id) {
                //
            }
        }
    }
</script>
