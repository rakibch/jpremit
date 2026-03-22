<template>
    <card-component title="Calculator Important Note" icon="ballot">
        <form @submit.prevent="submit">
            <b-field label="Important Note" horizontal>
                <b-field>
                    <b-textarea placeholder="Important Message for the calculator" rows="4" required/>
                </b-field>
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
</template>

<script>
    import CardComponent from '../common/CardComponent'
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'CalculatorNotesComponent',
        components: {
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
            }
        },
        methods: {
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
