<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateRedWalletCardsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('red_wallet_cards', function (Blueprint $table) {
            $table->id();
            $table->string('online_trans_en')->nullable();
            $table->string('online_trans_jp')->nullable();
            $table->string('online_trans_ch')->nullable();
            $table->string('multi_benef_en')->nullable();
            $table->string('multi_benef_jp')->nullable();
            $table->string('multi_benef_ch')->nullable();
            $table->string('use_multi_atm_en')->nullable();
            $table->string('use_multi_atm_jp')->nullable();
            $table->string('use_multi_atm_ch')->nullable();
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
        Schema::dropIfExists('red_wallet_cards');
    }
}
