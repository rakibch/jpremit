<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateBlackCardsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('black_cards', function (Blueprint $table) {
            $table->id();
            $table->string('benef_card_en')->nullable();
            $table->string('benef_card_jp')->nullable();
            $table->string('benef_card_ch')->nullable();
            $table->string('auto_transact_en')->nullable();
            $table->string('auto_transact_jp')->nullable();
            $table->string('auto_transact_ch')->nullable();
            $table->string('use_at_atm_en')->nullable();
            $table->string('use_at_atm_jp')->nullable();
            $table->string('use_at_atm_ch')->nullable();
            $table->integer('status')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('black_cards');
    }
}
