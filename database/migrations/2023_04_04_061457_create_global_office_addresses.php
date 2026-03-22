<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateGlobalOfficeAddresses extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('global_office_addresses', function (Blueprint $table) {
            $table->id();
            $table->string('office_name');
            $table->string('address');
            $table->string('phone_mobile');
            $table->string('email');
            $table->string('fax');
            $table->longText('coordination');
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
        Schema::dropIfExists('global_office_addresses');
    }
}
