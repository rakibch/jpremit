<template>
    <card-component title="Reviews" icon="chat">
        <button class="btn btn-list btn-secondary" @click="switchTab('review')">List</button>

        <!--Tab component-->
        <div v-if="!this.reviewListTab">
            <form @submit.prevent="saveReview">
                <b-field label="Reviewer Name" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.name" placeholder="Reviewer Full Name" name="name"/>
                    </b-field>
                </b-field>
                <b-field label="Reviewer Designation" horizontal>
                    <b-field>
                        <b-input icon="" v-model="form.designation" placeholder="Reviewer Designation"
                                 name="designation"/>
                    </b-field>
                </b-field>
                <b-field label="Reviewer Image or Logo" horizontal>
                    <review-image-picker-component v-model="customElementsForm.file"/>
                </b-field>
                <b-field label="Review" message="Review. Max 255 characters" horizontal>
                    <vue-editor v-model="form.review" :editorToolbar="customToolbar"></vue-editor>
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
        <div v-if="this.reviewListTab">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>S/L</th>
                    <th>Reviewer</th>
                    <th>Designation</th>
                    <th>Review</th>
                    <th>Modified</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr v-for="(review, index) in reviews" :key="review.id">
                    <td style="width: 50px;">{{ index += 1 }}</td>
                    <td>
                        <img :src="'/'+review.reviewer_image" width="150" class="img-thumbnail" alt="">
                        <strong class="d-block mt-2">{{ review.reviewer_name }}</strong>
                        <p class="text-muted ">{{ moment(review.created_at).format("DD MMM, YYYY hh:mm A")
                            }}</p>
                    </td>
                    <td>{{ review.reviewer_designation }}</td>
                    <td>{{ review.review | removeHtmlTags }}</td>
                    <td>{{ moment(review.updated_at).format('DD MMM, YYYY hh:mm:ss') }}</td>
                    <td>
                        <div class="btn-group" role="group">
                            <button class="btn btn-danger" @click="deleteReview(review.id)">Delete</button>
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
    import mapValues from 'lodash/mapValues'
    import ReviewImagePickerComponent from "../common/pickers/ReviewImagePickerComponent";
    import each from "lodash/each";
    import {VueEditor} from "vue2-editor";

    export default {
        name: 'ReviewComponent',
        components: {
            CardComponent,
            ReviewImagePickerComponent,
            VueEditor,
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
                reviews: [],
                reviewListTab: false,
                reviewData: {},
                isLoading: false,
                form: {
                    name: null,
                    designation: null,
                    review: null,
                },
                customElementsForm: {
                    file: null
                },
            }
        },
        methods: {
            fetchReviews() {
                axios.get(`/api/fetch/reviews`)
                    .then(response => {
                        this.reviews = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            deleteReview(id) {
                this.$buefy.dialog.confirm({
                    message: `Are you sure, you want to <b>delete</b> it?<br>This action cannot be undone.`,
                    onConfirm: () => {
                        axios.get(`/api/delete/review/` + id)
                            .then(response => {
                                this.$buefy.snackbar.open({
                                    message: response?.data?.message,
                                    type: 'is-success',
                                    queue: false,
                                });

                                this.fetchReviews();
                            })
                            .catch(error => {
                                this.$buefy.snackbar.open({
                                    message: error?.response?.data?.message,
                                    type: 'is-danger',
                                    queue: false,
                                });
                            })
                    }
                });
            },
            saveReview() {
                this.reviewData.reviewFileId = sessionStorage.getItem('review-file-id');
                this.reviewData.name = this.form.name;
                this.reviewData.designation = this.form.designation;
                this.reviewData.review = this.form.review;

                axios
                    .post('/api/store/review', this.reviewData)
                    .then(response => {
                        this.$buefy.snackbar.open({
                            message: response?.data?.message,
                            type: 'is-success',
                            queue: false,
                        });
                    })
                    .catch(error => {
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
                            });
                        })
                    });

                sessionStorage.removeItem('review-file-id');
            },
            switchTab(id) {
                if (id === 'review') {
                    this.reviewListTab = !this.reviewListTab;
                    if (this.reviewListTab) {
                        this.fetchReviews();
                    }
                }
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                });
            }
        }
    }
</script>
