<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Activity Logs
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section" style="margin-bottom: 300px;">
            <b-overlay :show="isLoading" rounded="sm">
                <card-component title="Activity Logs" icon="ballot">
                    <div class="d-flex align-items-center justify-content-end mb-3">
                        <strong>Search:</strong>
                        <label class="col-form-label ml-1 col-md-2">
                            <input type="search" class="form-control" v-model.lazy="keyword"
                                   placeholder="Search by keyword"/>
                        </label>
                    </div>

                    <!--DataTable-->
                    <b-table
                        hover
                        bordered
                        :items="activityLogs.data"
                        :fields="fields"
                    ></b-table>

                    <!--Pagination-->
                    <b-pagination
                        class="justify-content-end"
                        v-model="currentPage"
                        :total-rows="activityLogs.total"
                        :per-page="perPage"
                        first-text="First"
                        prev-text="Prev"
                        next-text="Next"
                        last-text="Last"
                    ></b-pagination>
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
        name: 'ActivityLogForms',
        components: {
            HeroBar,
            TitleBar,
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                keyword: '',
                perPage: 15,
                currentPage: 1,
                fields: ['id', 'log_name', 'description', 'subject_type', 'subject_id', 'properties', 'created_at'],
                activityLogs: [],
            }
        },
        watch: {
            activityLogs({per_page}) {
                this.perPage = per_page;
            },
            currentPage() {
                this.fetchAllActivityLogs();
            },
            keyword() {
                this.fetchAllActivityLogs();
            }
        },
        mounted() {
            this.fetchAllActivityLogs();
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
            fetchAllActivityLogs() {
                axios.get(`/api/fetch/activity-logs?page=${this.currentPage}`, {
                    params: {
                        keyword: this.keyword
                    }
                })
                    .then(response => {
                        this.activityLogs = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
        }
    }
</script>
