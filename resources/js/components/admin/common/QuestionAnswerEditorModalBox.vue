<template>
    <div v-if="isActive">
        <transition name="modal">
            <div class="modal-mask">
                <div class="modal-wrapper">
                    <div class="modal-dialog modal-lg" role="document">
                        <form @submit.prevent="submit" method="post">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title">Edit Q&A</h5>
                                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                        <span aria-hidden="true" @click="cancel">&times;</span>
                                    </button>
                                </div>
                                <div class="modal-body">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <table class="table table-striped table-condensed table-bordered">
                                                <tbody>
                                                <tr>
                                                    <th>Lang</th>
                                                    <td>{{ formData['lang'] }}</td>
                                                    <th>Category</th>
                                                    <td>{{ formData['category'] | camelCaseToString }}</td>
                                                </tr>
                                                <tr>
                                                    <th>Created</th>
                                                    <td>{{ moment(formData['created_at'])
                                                        .format("DD MMM YYYY, hh:mm:ss") }}
                                                    </td>
                                                    <th>Modified</th>
                                                    <td>{{ moment(formData['modified_at'])
                                                        .format("DD MMM YYYY, hh:mm:ss") }}
                                                    </td>
                                                </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                        <div class="col-md-12">
                                            <b-form-group
                                                label="Question:"
                                                class="font-weight-bold"
                                            >
                                                <b-form-input v-model="formData['question']"
                                                              placeholder="Your question. Max 255 characters"
                                                              maxlength="255"
                                                              required="required"></b-form-input>
                                            </b-form-group>
                                        </div>
                                        <div class="col-md-12">
                                            <b-form-group
                                                label="Answer:"
                                                class="font-weight-bold"
                                            >
                                                <vue-editor v-model="formData['answer']"
                                                            :editorToolbar="customToolbar"></vue-editor>
                                            </b-form-group>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" @click="cancel">Close</button>
                                    <button type="submit" class="btn btn-primary">Update</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </transition>
    </div>
</template>

<script>
    import {VueEditor} from "vue2-editor";

    export default {
        name: 'QuestionAnswerEditorModalBox',
        components: {VueEditor},
        props: {
            isActive: {
                type: Boolean,
                default: false
            },
            formData: {
                type: Object,
                default: {}
            }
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
            }
        },
        methods: {
            cancel() {
                this.$emit('cancel');
            },
            submit() {
                if (_.isEmpty(this.formData['question']) || _.isEmpty(this.formData['answer'])) {
                    return this.$buefy.snackbar.open({
                        message: "Question & Answer field can't be empty.",
                        queue: false
                    });
                }

                axios.post('/api/update/question/answer/' + this.formData.id, {
                    ...this.formData
                }).then(response => {
                    this.$buefy.snackbar.open({
                        message: response?.data?.message,
                        type: 'is-success',
                        queue: false,
                    });

                    this.$emit('confirm');
                }).catch(error => {
                    this.$buefy.snackbar.open({
                        message: error?.response?.data?.message,
                        type: 'is-danger',
                        queue: false,
                    });
                });
            }
        }
    }
</script>
