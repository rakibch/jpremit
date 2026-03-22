<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateAgentAddressesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('agent_addresses', function (Blueprint $table) {
            $table->id();
            $table->string('lang', 10)->nullable();
            $table->string('prefecture', 40)->nullable();
            $table->string('name', 80)->nullable();
            $table->text('address')->nullable();
            $table->text('map_url')->nullable();
            $table->string('phone', 80)->nullable();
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
        Schema::dropIfExists('agent_addresses');
    }
}
